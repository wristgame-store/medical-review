const cors={"Access-Control-Allow-Origin":"*","Access-Control-Allow-Methods":"GET, POST, OPTIONS","Access-Control-Allow-Headers":"Content-Type","Access-Control-Max-Age":"86400"};
const json=(data,status=200)=>new Response(JSON.stringify(data),{status,headers:{"Content-Type":"application/json; charset=utf-8",...cors}});
const fail=(message,status=400)=>json({error:message},status);
async function writeLimit(request,env){
 const ip=request.headers.get("CF-Connecting-IP")||"unknown";
 const digest=await crypto.subtle.digest("SHA-256",new TextEncoder().encode(ip));
 const hash=[...new Uint8Array(digest)].map(x=>x.toString(16).padStart(2,"0")).join("");
 const now=Math.floor(Date.now()/1000),bucket=Math.floor(now/3600)*3600,key="write:"+hash;
 await env.DB.prepare("INSERT INTO api_rate_limits (ip_hash,window_start,request_count) VALUES (?,?,1) ON CONFLICT(ip_hash) DO UPDATE SET request_count=CASE WHEN window_start < ? THEN 1 ELSE request_count+1 END, window_start=CASE WHEN window_start < ? THEN ? ELSE window_start END").bind(key,bucket,bucket,bucket,bucket).run();
 const row=await env.DB.prepare("SELECT request_count FROM api_rate_limits WHERE ip_hash=?").bind(key).first();
 return (row?.request_count||0)<=5;
}
export default {async fetch(request,env){
 const url=new URL(request.url);
 if(request.method==="OPTIONS")return new Response(null,{status:204,headers:cors});
 if(!url.pathname.startsWith("/api/"))return fail("Not found",404);
 try{
  if(url.pathname==="/api/health"&&request.method==="GET"){const row=await env.DB.prepare("SELECT 1 AS ok").first();return json({ok:row?.ok===1,service:"medical-review-api",database:"connected"});}
  if(url.pathname==="/api/specialties"&&request.method==="GET"){const {results}=await env.DB.prepare("SELECT id,name_bn,name_en FROM specialties WHERE is_active=1 ORDER BY name_en").all();return json({data:results});}
  if(url.pathname==="/api/doctors"&&request.method==="GET"){
   const search=(url.searchParams.get("search")||"").trim().slice(0,100),like="%"+search+"%",hospitalId=(url.searchParams.get("hospital_id")||"").trim();
   const sql=`SELECT d.id,d.name_bn,d.name_en,d.title_bn,d.title_en,d.qualifications_bn,d.qualifications_en,d.image_url,d.consultation_fee,d.is_featured,d.source_url,d.source_name,d.source_checked_at,d.registration_no,d.years_experience,
    (SELECT GROUP_CONCAT(h.name_bn,' • ') FROM doctor_hospitals dh JOIN hospitals h ON h.id=dh.hospital_id WHERE dh.doctor_id=d.id AND h.status='published') AS hospital_names_bn,
    (SELECT GROUP_CONCAT(h.name_en,' • ') FROM doctor_hospitals dh JOIN hospitals h ON h.id=dh.hospital_id WHERE dh.doctor_id=d.id AND h.status='published') AS hospital_names_en,
    (SELECT GROUP_CONCAT(COALESCE(h.area_en,h.address_en),' • ') FROM doctor_hospitals dh JOIN hospitals h ON h.id=dh.hospital_id WHERE dh.doctor_id=d.id AND h.status='published') AS hospital_areas_en,
    (SELECT GROUP_CONCAT(h.id,' • ') FROM doctor_hospitals dh JOIN hospitals h ON h.id=dh.hospital_id WHERE dh.doctor_id=d.id AND h.status='published') AS hospital_ids,
    (SELECT GROUP_CONCAT(s.name_en,' • ') FROM doctor_specialties ds JOIN specialties s ON s.id=ds.specialty_id WHERE ds.doctor_id=d.id AND s.is_active=1) AS specialty_names,
    (SELECT ROUND(AVG(r.rating),1) FROM reviews r WHERE r.doctor_id=d.id AND r.status='approved') AS rating,
    (SELECT COUNT(*) FROM reviews r WHERE r.doctor_id=d.id AND r.status='approved') AS review_count
    FROM doctors d WHERE d.status='published'
    AND (?='' OR d.name_en LIKE ? OR d.title_en LIKE ? OR COALESCE(d.qualifications_en,'') LIKE ? OR EXISTS(SELECT 1 FROM doctor_hospitals dh JOIN hospitals h ON h.id=dh.hospital_id WHERE dh.doctor_id=d.id AND h.name_en LIKE ?) OR EXISTS(SELECT 1 FROM doctor_specialties ds JOIN specialties s ON s.id=ds.specialty_id WHERE ds.doctor_id=d.id AND s.name_en LIKE ?))
    AND (?='' OR EXISTS(SELECT 1 FROM doctor_hospitals dh WHERE dh.doctor_id=d.id AND dh.hospital_id=?))
    ORDER BY d.is_featured DESC,d.name_en LIMIT 1000`;
   const {results}=await env.DB.prepare(sql).bind(search,like,like,like,like,like,hospitalId,hospitalId).all();return json({data:results,count:results.length});
  }
  if(url.pathname==="/api/hospitals"&&request.method==="GET"){
   const {results}=await env.DB.prepare(`SELECT h.id,h.name_bn,h.name_en,h.address_bn,h.address_en,h.area_bn,h.area_en,h.phone,h.website,h.image_url,h.is_featured,h.source_url,h.source_checked_at,
    (SELECT ROUND(AVG(r.rating),1) FROM reviews r WHERE r.hospital_id=h.id AND r.status='approved') AS rating,
    (SELECT COUNT(*) FROM reviews r WHERE r.hospital_id=h.id AND r.status='approved') AS review_count,
    (SELECT COUNT(DISTINCT dh.doctor_id) FROM doctor_hospitals dh JOIN doctors d ON d.id=dh.doctor_id WHERE dh.hospital_id=h.id AND d.status='published') AS doctor_count,
    (SELECT GROUP_CONCAT(DISTINCT d.title_en,' • ') FROM doctor_hospitals dh JOIN doctors d ON d.id=dh.doctor_id WHERE dh.hospital_id=h.id AND d.status='published') AS departments
    FROM hospitals h WHERE h.status='published' ORDER BY h.name_en LIMIT 100`).all();return json({data:results,count:results.length});
  }
  if(url.pathname==="/api/reviews"&&request.method==="GET"){
   const doctorId=url.searchParams.get("doctor_id"),hospitalId=url.searchParams.get("hospital_id");if((!doctorId&&!hospitalId)||(doctorId&&hospitalId))return fail("Choose exactly one doctor_id or hospital_id");
   const stmt=doctorId?env.DB.prepare("SELECT id,doctor_id,rating,title,body,created_at FROM reviews WHERE doctor_id=? AND status='approved' ORDER BY created_at DESC LIMIT 50").bind(doctorId):env.DB.prepare("SELECT id,hospital_id,rating,title,body,created_at FROM reviews WHERE hospital_id=? AND status='approved' ORDER BY created_at DESC LIMIT 50").bind(hospitalId);
   const {results}=await stmt.all();return json({data:results});
  }
  if(url.pathname==="/api/reviews"&&request.method==="POST"){
   const length=Number(request.headers.get("content-length")||0);if(length>12000)return fail("Request too large",413);
   const body=await request.json(),doctorId=typeof body.doctor_id==="string"?body.doctor_id.trim():"",hospitalId=typeof body.hospital_id==="string"?body.hospital_id.trim():"";
   if((!doctorId&&!hospitalId)||(doctorId&&hospitalId))return fail("Select exactly one doctor or hospital");
   const rating=Number(body.rating),reviewText=typeof body.body==="string"?body.body.trim():"",title=typeof body.title==="string"?body.title.trim().slice(0,160):null,visitDate=typeof body.visit_date==="string"&&/^\\d{4}-\\d{2}-\\d{2}$/.test(body.visit_date)?body.visit_date:null;
   if(!Number.isInteger(rating)||rating<1||rating>5)return fail("Rating must be between 1 and 5");if(reviewText.length<10||reviewText.length>5000)return fail("Review must be 10–5000 characters");
   const target=doctorId?await env.DB.prepare("SELECT id FROM doctors WHERE id=? AND status='published'").bind(doctorId).first():await env.DB.prepare("SELECT id FROM hospitals WHERE id=? AND status='published'").bind(hospitalId).first();if(!target)return fail("Selected profile was not found",404);
   if(!await writeLimit(request,env))return fail("Too many submissions. Please try again later.",429);
   const id=crypto.randomUUID();await env.DB.prepare("INSERT INTO reviews (id,doctor_id,hospital_id,rating,title,body,visit_date,status) VALUES (?,?,?,?,?,?,?,'pending')").bind(id,doctorId||null,hospitalId||null,rating,title,reviewText,visitDate).run();return json({message:"Review received and awaiting moderation",id,status:"pending"},201);
  }
  if(url.pathname==="/api/reports"&&request.method==="POST"){
   const body=await request.json(),reviewId=typeof body.review_id==="string"?body.review_id.trim():"",reason=body.reason;if(!reviewId||!["misleading","inappropriate","other"].includes(reason))return fail("A valid review_id and reason are required");
   const exists=await env.DB.prepare("SELECT id FROM reviews WHERE id=? AND status='approved'").bind(reviewId).first();if(!exists)return fail("Review not found",404);if(!await writeLimit(request,env))return fail("Too many submissions. Please try again later.",429);
   const id=crypto.randomUUID();await env.DB.prepare("INSERT INTO review_reports (id,review_id,reason,details) VALUES (?,?,?,?)").bind(id,reviewId,reason,typeof body.details==="string"?body.details.trim().slice(0,1000):null).run();return json({message:"Report received",id,status:"pending"},201);
  }
  return fail("Not found",404);
 }catch(error){console.error(JSON.stringify({event:"api_error",path:url.pathname,message:String(error)}));return fail("Internal server error",500);}
}};