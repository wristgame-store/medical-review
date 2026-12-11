import { createTursoD1Compat } from "./turso-d1-compat.js";
const cors={"Access-Control-Allow-Origin":"*","Access-Control-Allow-Methods":"GET, POST, PATCH, DELETE, OPTIONS","Access-Control-Allow-Headers":"Content-Type, Authorization, X-Admin-Setup-Key","Access-Control-Max-Age":"86400"};
const json=(data,status=200)=>new Response(JSON.stringify(data),{status,headers:{"Content-Type":"application/json; charset=utf-8",...cors}});
const fail=(message,status=400)=>json({error:message},status);
const divisions=[{id:"dhaka",name_bn:"ঢাকা",name_en:"Dhaka"},{id:"chattogram",name_bn:"চট্টগ্রাম",name_en:"Chattogram"},{id:"khulna",name_bn:"খুলনা",name_en:"Khulna"},{id:"rajshahi",name_bn:"রাজশাহী",name_en:"Rajshahi"},{id:"barishal",name_bn:"বরিশাল",name_en:"Barishal"},{id:"sylhet",name_bn:"সিলেট",name_en:"Sylhet"},{id:"rangpur",name_bn:"রংপুর",name_en:"Rangpur"},{id:"mymensingh",name_bn:"ময়মনসিংহ",name_en:"Mymensingh"}];
const districts=[{"division_en":"Barishal","division_bn":"বরিশাল","name_en":"Barguna","name_bn":"বরগুনা"},{"division_en":"Barishal","division_bn":"বরিশাল","name_en":"Barishal","name_bn":"বরিশাল"},{"division_en":"Barishal","division_bn":"বরিশাল","name_en":"Bhola","name_bn":"ভোলা"},{"division_en":"Barishal","division_bn":"বরিশাল","name_en":"Jhalokathi","name_bn":"ঝালকাঠি"},{"division_en":"Barishal","division_bn":"বরিশাল","name_en":"Patuakhali","name_bn":"পটুয়াখালী"},{"division_en":"Barishal","division_bn":"বরিশাল","name_en":"Pirojpur","name_bn":"পিরোজপুর"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Bandarban","name_bn":"বান্দরবান"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Brahmanbaria","name_bn":"ব্রাহ্মণবাড়িয়া"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Chandpur","name_bn":"চাঁদপুর"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Chattogram","name_bn":"চট্টগ্রাম"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Cumilla","name_bn":"কুমিল্লা"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Cox's Bazar","name_bn":"কক্সবাজার"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Feni","name_bn":"ফেনী"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Khagrachari","name_bn":"খাগড়াছড়ি"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Lakshmipur","name_bn":"লক্ষ্মীপুর"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Noakhali","name_bn":"নোয়াখালী"},{"division_en":"Chattogram","division_bn":"চট্টগ্রাম","name_en":"Rangamati","name_bn":"রাঙামাটি"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Dhaka","name_bn":"ঢাকা"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Faridpur","name_bn":"ফরিদপুর"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Gazipur","name_bn":"গাজীপুর"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Gopalganj","name_bn":"গোপালগঞ্জ"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Kishoreganj","name_bn":"কিশোরগঞ্জ"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Madaripur","name_bn":"মাদারীপুর"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Manikganj","name_bn":"মানিকগঞ্জ"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Munshiganj","name_bn":"মুন্সীগঞ্জ"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Narayanganj","name_bn":"নারায়ণগঞ্জ"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Narsingdi","name_bn":"নরসিংদী"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Rajbari","name_bn":"রাজবাড়ী"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Shariatpur","name_bn":"শরীয়তপুর"},{"division_en":"Dhaka","division_bn":"ঢাকা","name_en":"Tangail","name_bn":"টাঙ্গাইল"},{"division_en":"Khulna","division_bn":"খুলনা","name_en":"Bagerhat","name_bn":"বাগেরহাট"},{"division_en":"Khulna","division_bn":"খুলনা","name_en":"Chuadanga","name_bn":"চুয়াডাঙ্গা"},{"division_en":"Khulna","division_bn":"খুলনা","name_en":"Jashore","name_bn":"যশোর"},{"division_en":"Khulna","division_bn":"খুলনা","name_en":"Jhenaidah","name_bn":"ঝিনাইদহ"},{"division_en":"Khulna","division_bn":"খুলনা","name_en":"Khulna","name_bn":"খুলনা"},{"division_en":"Khulna","division_bn":"খুলনা","name_en":"Kushtia","name_bn":"কুষ্টিয়া"},{"division_en":"Khulna","division_bn":"খুলনা","name_en":"Magura","name_bn":"মাগুরা"},{"division_en":"Khulna","division_bn":"খুলনা","name_en":"Meherpur","name_bn":"মেহেরপুর"},{"division_en":"Khulna","division_bn":"খুলনা","name_en":"Narail","name_bn":"নড়াইল"},{"division_en":"Khulna","division_bn":"খুলনা","name_en":"Satkhira","name_bn":"সাতক্ষীরা"},{"division_en":"Mymensingh","division_bn":"ময়মনসিংহ","name_en":"Jamalpur","name_bn":"জামালপুর"},{"division_en":"Mymensingh","division_bn":"ময়মনসিংহ","name_en":"Mymensingh","name_bn":"ময়মনসিংহ"},{"division_en":"Mymensingh","division_bn":"ময়মনসিংহ","name_en":"Netrakona","name_bn":"নেত্রকোণা"},{"division_en":"Mymensingh","division_bn":"ময়মনসিংহ","name_en":"Sherpur","name_bn":"শেরপুর"},{"division_en":"Rajshahi","division_bn":"রাজশাহী","name_en":"Bogura","name_bn":"বগুড়া"},{"division_en":"Rajshahi","division_bn":"রাজশাহী","name_en":"Chapainawabganj","name_bn":"চাঁপাইনবাবগঞ্জ"},{"division_en":"Rajshahi","division_bn":"রাজশাহী","name_en":"Joypurhat","name_bn":"জয়পুরহাট"},{"division_en":"Rajshahi","division_bn":"রাজশাহী","name_en":"Naogaon","name_bn":"নওগাঁ"},{"division_en":"Rajshahi","division_bn":"রাজশাহী","name_en":"Natore","name_bn":"নাটোর"},{"division_en":"Rajshahi","division_bn":"রাজশাহী","name_en":"Pabna","name_bn":"পাবনা"},{"division_en":"Rajshahi","division_bn":"রাজশাহী","name_en":"Rajshahi","name_bn":"রাজশাহী"},{"division_en":"Rajshahi","division_bn":"রাজশাহী","name_en":"Sirajganj","name_bn":"সিরাজগঞ্জ"},{"division_en":"Rangpur","division_bn":"রংপুর","name_en":"Dinajpur","name_bn":"দিনাজপুর"},{"division_en":"Rangpur","division_bn":"রংপুর","name_en":"Gaibandha","name_bn":"গাইবান্ধা"},{"division_en":"Rangpur","division_bn":"রংপুর","name_en":"Kurigram","name_bn":"কুড়িগ্রাম"},{"division_en":"Rangpur","division_bn":"রংপুর","name_en":"Lalmonirhat","name_bn":"লালমনিরহাট"},{"division_en":"Rangpur","division_bn":"রংপুর","name_en":"Nilphamari","name_bn":"নীলফামারী"},{"division_en":"Rangpur","division_bn":"রংপুর","name_en":"Panchagarh","name_bn":"পঞ্চগড়"},{"division_en":"Rangpur","division_bn":"রংপুর","name_en":"Rangpur","name_bn":"রংপুর"},{"division_en":"Rangpur","division_bn":"রংপুর","name_en":"Thakurgaon","name_bn":"ঠাকুরগাঁও"},{"division_en":"Sylhet","division_bn":"সিলেট","name_en":"Habiganj","name_bn":"হবিগঞ্জ"},{"division_en":"Sylhet","division_bn":"সিলেট","name_en":"Maulvibazar","name_bn":"মৌলভীবাজার"},{"division_en":"Sylhet","division_bn":"সিলেট","name_en":"Sunamganj","name_bn":"সুনামগঞ্জ"},{"division_en":"Sylhet","division_bn":"সিলেট","name_en":"Sylhet","name_bn":"সিলেট"}];

const enc=new TextEncoder();
const toB64=bytes=>btoa(String.fromCharCode(...new Uint8Array(bytes)));
const fromB64=value=>Uint8Array.from(atob(value),c=>c.charCodeAt(0));
const hex=bytes=>[...new Uint8Array(bytes)].map(x=>x.toString(16).padStart(2,"0")).join("");
async function digest(value){return hex(await crypto.subtle.digest("SHA-256",enc.encode(value)));}
async function passwordHash(password,saltBytes=crypto.getRandomValues(new Uint8Array(16)),iterations=100000){
 const key=await crypto.subtle.importKey("raw",enc.encode(password),"PBKDF2",false,["deriveBits"]);
 const bits=await crypto.subtle.deriveBits({name:"PBKDF2",hash:"SHA-256",salt:saltBytes,iterations},key,256);
 return "pbkdf2$"+iterations+"$"+toB64(saltBytes)+"$"+toB64(bits);
}
async function passwordMatches(password,stored){
 try{const [kind,rounds,salt,expected]=stored.split("$");if(kind!=="pbkdf2")return false;const actual=await passwordHash(password,fromB64(salt),Number(rounds));return actual===stored;}catch{return false;}
}
async function adminSession(request,env){
 const token=(request.headers.get("Authorization")||"").replace(/^Bearer\s+/i,"").trim();if(!token)return null;
 const tokenHash=await digest(token);
 return await env.DB.prepare("SELECT u.id,u.name,u.email,u.role FROM admin_sessions s JOIN users u ON u.id=s.user_id WHERE s.token_hash=? AND s.expires_at>datetime('now') AND u.status='active' AND u.role IN ('admin','moderator')").bind(tokenHash).first();
}
async function createAdminSession(userId,env){
 const token=hex(crypto.getRandomValues(new Uint8Array(32))),tokenHash=await digest(token),expires=new Date(Date.now()+12*60*60*1000).toISOString().replace("T"," ").slice(0,19);
 await env.DB.prepare("INSERT INTO admin_sessions (id,user_id,token_hash,expires_at) VALUES (?,?,?,?)").bind(crypto.randomUUID(),userId,tokenHash,expires).run();
 return {token,expires_at:expires};
}

async function patientSession(request,env){
 const token=(request.headers.get("Authorization")||"").replace(/^Bearer\s+/i,"").trim();if(!token)return null;
 const tokenHash=await digest(token);
 return await env.DB.prepare("SELECT u.id,u.name,u.email,u.role FROM user_sessions s JOIN users u ON u.id=s.user_id WHERE s.token_hash=? AND s.expires_at>datetime('now') AND u.status='active' AND u.role='user'").bind(tokenHash).first();
}
async function createPatientSession(userId,env){
 const token=hex(crypto.getRandomValues(new Uint8Array(32))),tokenHash=await digest(token),expires=new Date(Date.now()+30*24*60*60*1000).toISOString().replace("T"," ").slice(0,19);
 await env.DB.prepare("INSERT INTO user_sessions (id,user_id,token_hash,expires_at) VALUES (?,?,?,?)").bind(crypto.randomUUID(),userId,tokenHash,expires).run();
 return {token,expires_at:expires};
}

async function rateLimit(request,env,prefix,maxRequests){
 const ip=request.headers.get("CF-Connecting-IP")||"unknown";
 const digest=await crypto.subtle.digest("SHA-256",new TextEncoder().encode(ip));
 const hash=[...new Uint8Array(digest)].map(x=>x.toString(16).padStart(2,"0")).join("");
 const now=Math.floor(Date.now()/1000),bucket=Math.floor(now/3600)*3600,key=prefix+":"+hash;
 await env.DB.prepare("INSERT INTO api_rate_limits (ip_hash,window_start,request_count) VALUES (?,?,1) ON CONFLICT(ip_hash) DO UPDATE SET request_count=CASE WHEN window_start < ? THEN 1 ELSE request_count+1 END, window_start=CASE WHEN window_start < ? THEN ? ELSE window_start END").bind(key,bucket,bucket,bucket,bucket).run();
 const row=await env.DB.prepare("SELECT request_count FROM api_rate_limits WHERE ip_hash=?").bind(key).first();
 return (row?.request_count||0)<=maxRequests;
}
async function writeLimit(request,env){return rateLimit(request,env,"write",5);}
async function authLimit(request,env){return rateLimit(request,env,"patient-auth",10);}
export default {async fetch(request,env){
 if(!env.DB){
  try{env={...env,DB:createTursoD1Compat(env)};}catch(error){console.error(JSON.stringify({event:"turso_init_error",message:String(error)}));return fail("Database connection is not configured",503);}
 }
 const url=new URL(request.url);
 if(request.method==="OPTIONS")return new Response(null,{status:204,headers:cors});
 if(!url.pathname.startsWith("/api/"))return fail("Not found",404);
 try{
  if(url.pathname==="/api/health"&&request.method==="GET"){const row=await env.DB.prepare("SELECT 1 AS ok").first();return json({ok:row?.ok===1,service:"medical-review-api",database:"connected",database_provider:env.TURSO_DATABASE_URL?"turso":"cloudflare-d1"});}
  if(url.pathname==="/api/divisions"&&request.method==="GET")return json({data:divisions});
  if(url.pathname==="/api/districts"&&request.method==="GET"){const division=(url.searchParams.get("division")||"").trim();return json({data:districts.filter(d=>!division||d.division_en.toLowerCase()===division.toLowerCase())});}
  if(url.pathname==="/api/specialties"&&request.method==="GET"){const {results}=await env.DB.prepare("SELECT id,name_bn,name_en FROM specialties WHERE is_active=1 ORDER BY name_en").all();return json({data:results});}
  if(url.pathname==="/api/doctors"&&request.method==="GET"){
   const search=(url.searchParams.get("search")||"").trim().slice(0,100),like="%"+search+"%",hospitalId=(url.searchParams.get("hospital_id")||"").trim();
   const sql=`SELECT d.id,d.name_bn,d.name_en,d.title_bn,d.title_en,d.qualifications_bn,d.qualifications_en,d.image_url,d.image_source_url,d.consultation_fee,d.is_featured,d.source_url,d.source_name,d.source_checked_at,d.registration_no,d.years_experience,
    (SELECT GROUP_CONCAT(h.name_bn,' • ') FROM doctor_hospitals dh JOIN hospitals h ON h.id=dh.hospital_id WHERE dh.doctor_id=d.id AND h.status='published') AS hospital_names_bn,
    (SELECT GROUP_CONCAT(h.name_en,' • ') FROM doctor_hospitals dh JOIN hospitals h ON h.id=dh.hospital_id WHERE dh.doctor_id=d.id AND h.status='published') AS hospital_names_en,
    (SELECT GROUP_CONCAT(COALESCE(h.area_en,h.address_en),' • ') FROM doctor_hospitals dh JOIN hospitals h ON h.id=dh.hospital_id WHERE dh.doctor_id=d.id AND h.status='published') AS hospital_areas_en,
    (SELECT GROUP_CONCAT(h.id,' • ') FROM doctor_hospitals dh JOIN hospitals h ON h.id=dh.hospital_id WHERE dh.doctor_id=d.id AND h.status='published') AS hospital_ids,
    (SELECT GROUP_CONCAT(s.name_en,' • ') FROM doctor_specialties ds JOIN specialties s ON s.id=ds.specialty_id WHERE ds.doctor_id=d.id AND s.is_active=1) AS specialty_names,
    (SELECT ROUND(AVG(r.rating),1) FROM reviews r WHERE r.doctor_id=d.id AND r.status='approved') AS rating,
    (SELECT COUNT(*) FROM reviews r WHERE r.doctor_id=d.id AND r.status='approved') AS review_count
    FROM doctors d WHERE d.status='published'
    AND EXISTS(SELECT 1 FROM doctor_hospitals dx JOIN hospitals hx ON hx.id=dx.hospital_id WHERE dx.doctor_id=d.id AND hx.status='published' AND 1=1)
    AND (?='' OR d.name_en LIKE ? OR d.title_en LIKE ? OR COALESCE(d.qualifications_en,'') LIKE ? OR EXISTS(SELECT 1 FROM doctor_hospitals dh JOIN hospitals h ON h.id=dh.hospital_id WHERE dh.doctor_id=d.id AND h.name_en LIKE ?) OR EXISTS(SELECT 1 FROM doctor_specialties ds JOIN specialties s ON s.id=ds.specialty_id WHERE ds.doctor_id=d.id AND s.name_en LIKE ?))
    AND (?='' OR EXISTS(SELECT 1 FROM doctor_hospitals dh WHERE dh.doctor_id=d.id AND dh.hospital_id=?))
    ORDER BY d.is_featured DESC,d.name_en LIMIT 1000`;
   const {results}=await env.DB.prepare(sql).bind(search,like,like,like,like,like,hospitalId,hospitalId).all();return json({data:results,count:results.length});
  }
  if(url.pathname==="/api/hospitals"&&request.method==="GET"){
   const division=(url.searchParams.get("division")||"").trim(),district=(url.searchParams.get("district")||"").trim(),dhakaCityOnly=district.toLowerCase()==="dhaka"?1:0;
   const {results}=await env.DB.prepare(`SELECT h.id,h.name_bn,h.name_en,h.address_bn,h.address_en,h.area_bn,h.area_en,h.district_en,h.division_bn,h.division_en,h.phone,h.website,h.image_url,h.image_source_url,h.is_featured,h.source_url,h.source_checked_at,h.facility_type,
    rs.rating AS rating,COALESCE(rs.review_count,0) AS review_count,COALESCE(ds.doctor_count,0) AS doctor_count,dep.departments AS departments
    FROM hospitals h
    LEFT JOIN (SELECT hospital_id,ROUND(AVG(rating),1) AS rating,COUNT(*) AS review_count FROM reviews WHERE status='approved' GROUP BY hospital_id) rs ON rs.hospital_id=h.id
    LEFT JOIN (SELECT dh.hospital_id,COUNT(DISTINCT d.id) AS doctor_count FROM doctor_hospitals dh JOIN doctors d ON d.id=dh.doctor_id WHERE d.status='published' GROUP BY dh.hospital_id) ds ON ds.hospital_id=h.id
    LEFT JOIN (SELECT hospital_id,GROUP_CONCAT(title_en,' • ') AS departments FROM (SELECT DISTINCT dh.hospital_id AS hospital_id,d.title_en AS title_en FROM doctor_hospitals dh JOIN doctors d ON d.id=dh.doctor_id WHERE d.status='published' AND d.title_en IS NOT NULL) GROUP BY hospital_id) dep ON dep.hospital_id=h.id
    WHERE h.status='published' AND 1=1 AND (?='' OR h.division_en=? OR h.division_bn=?) AND (?='' OR h.district_en=?) AND (?=0 OR h.area_en IN ('Adabor','Agargaon','Bhasan Tek','Badda','Banani','Bangshal','Bhasan Tek','Cantonment','Dakshinkhan','Demra','Dhanmondi','Gendaria','Gulshan','Jatrabari','Kadamtali','Kafrul','Kalabagan','Kamrangir Char','Khilgaon','Khilkhet','Kotwali','Lalbag','Mirpur','Mohammadpur','Motijheel','New Market','Pallabi','Paltan','Rampura','Sabujbag','Shah Ali','Shahbag','Shajahanpur','Sher-e-bangla Nagar','Shyampur','Sutrapur','Tejgaon','Turag','Uttar Khan','Uttara  Paschim','Uttara  Purba','Bhatara','Wari','Ramna','Mohakhali, Dhaka','Tejgaon Ind. Area','Sher-e-Bangla Nagar, Dhaka','Mirpur, Dhaka','Old Dhaka','Mitford, Dhaka','Mugda Para','Chak Bazar','Agargaon, Dhaka','Tejgaon, Dhaka','Shyamoli','Shekhertek','Lalmatia','Jigatola','Kallyanpur','Hazaribagh','Elephant Road','New Market','Shukrabad','Kathalbagan','Asad Gate','Mirpur 1','Mirpur 2','Mirpur 6','Mirpur 7','Basila','Mirpur 10','Mirpur 11','Mirpur 12','Mirpur 13','Mirpur 14','Rupnagar','Darus Salam','Gabtoli','Paikpara','Shewrapara','Kazipara','Ibrahimpur','Uttara','Abdullahpur','Aftabnagar','Airport','Ashkona','Baridhara','Bashundhara R/A','Diabari','Gulshan 1','Gulshan 2','Kuril','Middle Badda','Merul Badda','Mohakhali','Nadda','Niketan','Nikunja','North Badda','South Badda','Banshree','Tejkunipara','Nakhalpara','Farmgate','Karwan Bazar','Monipuripara','Moghbazar','Malibagh','Shantinagar','Kakrail','Sher-e-Bangla Nagar','Eskaton','Siddheshwari','Shahjahanpur','Kamalapur','Arambagh','Fakirapul','Segunbagicha','Basabo','Goran','Madartek','Maniknagar','Sadarghat','Mugda','Azimpur','Lalbagh','Nawabpur','Islampur','Shakhari Bazar','Tatibazar','Laxmibazar','Dholai Khal','Palashi','Jurain','Postogola','Sayedabad','Dholaipar','Shanir Akhra','Matuail') OR (h.area_en='Dhaka' AND h.id NOT IN ('dghs-2243','dghs-23073'))) ORDER BY h.name_en LIMIT 10000`).bind(division,division,division,district,district,dhakaCityOnly).all();return json({data:results,count:results.length});
  }
  if(url.pathname==="/api/reviews/recent"&&request.method==="GET"){
   const {results}=await env.DB.prepare("SELECT r.id,r.rating,r.title,r.body,r.created_at,COALESCE(d.name_bn,h.name_bn) AS profile_name_bn,COALESCE(d.name_en,h.name_en) AS profile_name_en,EXISTS(SELECT 1 FROM review_photos p WHERE p.review_id=r.id) AS has_photo FROM reviews r LEFT JOIN doctors d ON d.id=r.doctor_id LEFT JOIN hospitals h ON h.id=r.hospital_id WHERE r.status='approved' ORDER BY r.created_at DESC LIMIT 12").all();
   return json({data:results,count:results.length});
  }
  if(url.pathname==="/api/auth/register"&&request.method==="POST"){
   const body=await request.json(),name=typeof body.name==="string"?body.name.trim().slice(0,100):"",email=typeof body.email==="string"?body.email.trim().toLowerCase().slice(0,160):"",password=typeof body.password==="string"?body.password:"";
   if(name.length<2||!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)||password.length<10||password.length>128)return fail("Enter your name, a valid email, and a password of 10–128 characters");
   if(!await authLimit(request,env))return fail("Too many account attempts. Please try again later.",429);
   const existing=await env.DB.prepare("SELECT id FROM users WHERE email=?").bind(email).first();if(existing)return fail("An account with this email already exists",409);
   const id=crypto.randomUUID(),hash=await passwordHash(password);
   await env.DB.prepare("INSERT INTO users (id,name,email,password_hash,role,status) VALUES (?,?,?,?,'user','active')").bind(id,name,email,hash).run();
   const session=await createPatientSession(id,env);return json({message:"Account created",user:{id,name,email,role:"user",email_verified:false},...session},201);
  }
  if(url.pathname==="/api/auth/login"&&request.method==="POST"){
   const body=await request.json(),email=typeof body.email==="string"?body.email.trim().toLowerCase():"",password=typeof body.password==="string"?body.password:"";
   if(!await authLimit(request,env))return fail("Too many account attempts. Please try again later.",429);
   const user=await env.DB.prepare("SELECT id,name,email,password_hash,role FROM users WHERE email=? AND status='active' AND role='user'").bind(email).first();
   if(!user||!await passwordMatches(password,user.password_hash))return fail("Email or password is incorrect",401);
   const session=await createPatientSession(user.id,env);return json({user:{id:user.id,name:user.name,email:user.email,role:"user"},...session});
  }
  if(url.pathname==="/api/auth/me"&&request.method==="GET"){
   const user=await patientSession(request,env);if(!user)return fail("Patient login required",401);return json({user});
  }
  if(url.pathname==="/api/auth/logout"&&request.method==="POST"){
   const token=(request.headers.get("Authorization")||"").replace(/^Bearer\s+/i,"").trim();if(token)await env.DB.prepare("DELETE FROM user_sessions WHERE token_hash=?").bind(await digest(token)).run();return json({ok:true});
  }
  if(url.pathname==="/api/patient/reviews"&&request.method==="GET"){
   const user=await patientSession(request,env);if(!user)return fail("Patient login required",401);
   const {results}=await env.DB.prepare("SELECT r.id,r.rating,r.title,r.body,r.visit_date,r.status,r.moderation_note,r.created_at,r.updated_at,r.doctor_id,r.hospital_id,COALESCE(d.name_bn,h.name_bn) AS profile_name_bn,COALESCE(d.name_en,h.name_en) AS profile_name_en,CASE WHEN r.doctor_id IS NOT NULL THEN 'doctor' ELSE 'hospital' END AS profile_type FROM reviews r LEFT JOIN doctors d ON d.id=r.doctor_id LEFT JOIN hospitals h ON h.id=r.hospital_id WHERE r.user_id=? ORDER BY r.created_at DESC LIMIT 100").bind(user.id).all();
   return json({user:{id:user.id,name:user.name,email:user.email},data:results,count:results.length});
  }
  const patientReviewId=url.pathname.startsWith("/api/patient/reviews/")?url.pathname.slice("/api/patient/reviews/".length):"";
  if(patientReviewId&&request.method==="DELETE"){
   const user=await patientSession(request,env);if(!user)return fail("Patient login required",401);
   const result=await env.DB.prepare("DELETE FROM reviews WHERE id=? AND user_id=? AND status='pending'").bind(patientReviewId,user.id).run();
   if(!result.meta?.changes)return fail("Only your pending reviews can be withdrawn",404);
   return json({ok:true,id:patientReviewId,message:"Pending review withdrawn"});
  }
  const publicPhotoMatch=url.pathname.match(/^\/api\/reviews\/([a-f0-9-]+)\/photo$/i);
  if(publicPhotoMatch&&request.method==="GET"){
   const photo=await env.DB.prepare("SELECT p.mime_type,p.photo_data FROM review_photos p JOIN reviews r ON r.id=p.review_id WHERE p.review_id=? AND r.status='approved'").bind(publicPhotoMatch[1]).first();
   if(!photo)return fail("Photo not found",404);const bytes=Uint8Array.from(atob(photo.photo_data),c=>c.charCodeAt(0));return new Response(bytes,{headers:{"Content-Type":photo.mime_type,"Cache-Control":"public, max-age=300",...cors}});
  }
  if(url.pathname==="/api/reviews"&&request.method==="GET"){
   const doctorId=url.searchParams.get("doctor_id"),hospitalId=url.searchParams.get("hospital_id");if((!doctorId&&!hospitalId)||(doctorId&&hospitalId))return fail("Choose exactly one doctor_id or hospital_id");
   const stmt=doctorId?env.DB.prepare("SELECT r.id,r.doctor_id,r.rating,r.title,r.body,r.created_at,EXISTS(SELECT 1 FROM review_photos p WHERE p.review_id=r.id) AS has_photo FROM reviews r WHERE r.doctor_id=? AND r.status='approved' ORDER BY r.created_at DESC LIMIT 50").bind(doctorId):env.DB.prepare("SELECT r.id,r.hospital_id,r.rating,r.title,r.body,r.created_at,EXISTS(SELECT 1 FROM review_photos p WHERE p.review_id=r.id) AS has_photo FROM reviews r WHERE r.hospital_id=? AND r.status='approved' ORDER BY r.created_at DESC LIMIT 50").bind(hospitalId);
   const {results}=await stmt.all();return json({data:results});
  }
  if(url.pathname==="/api/reviews"&&request.method==="POST"){
   const user=await patientSession(request,env);if(!user)return fail("Please sign in before submitting a review",401);
   const length=Number(request.headers.get("content-length")||0);if(length>700000)return fail("Request too large. Please use a smaller photo.",413);
   const body=await request.json();let doctorId=typeof body.doctor_id==="string"?body.doctor_id.trim():"",hospitalId=typeof body.hospital_id==="string"?body.hospital_id.trim():"";
   const custom=body.custom_target===true;
   if(custom){doctorId="";hospitalId="";}
   const rating=Number(body.rating),reviewText=typeof body.body==="string"?body.body.trim():"",title=typeof body.title==="string"?body.title.trim().slice(0,160):null,visitDate=typeof body.visit_date==="string"&&/^\d{4}-\d{2}-\d{2}$/.test(body.visit_date)?body.visit_date:null;
   if(!Number.isInteger(rating)||rating<1||rating>5)return fail("Rating must be between 1 and 5");
   if(reviewText.length<10||reviewText.length>5000)return fail("Review must be 10–5000 characters");
   const photo=body.photo&&typeof body.photo.data==="string"?body.photo:null;
   if(photo&&(!["image/jpeg","image/png","image/webp"].includes(photo.mime_type)||photo.data.length>440000||!/^[A-Za-z0-9+/]+={0,2}$/.test(photo.data)))return fail("Photo must be JPG, PNG or WebP and no larger than 320 KB");
   if(!await writeLimit(request,env))return fail("Too many submissions. Please try again later.",429);
   if(custom){
    const facilityName=typeof body.facility_name==="string"?body.facility_name.trim().slice(0,160):"",doctorName=typeof body.doctor_name==="string"?body.doctor_name.trim().slice(0,160):"",specialty=typeof body.specialty==="string"?body.specialty.trim().slice(0,120):"",qualifications=typeof body.doctor_qualifications==="string"?body.doctor_qualifications.trim().slice(0,500):"";
    const division=typeof body.division_en==="string"?body.division_en.trim():"",district=typeof body.district_en==="string"?body.district_en.trim():"",upazila=typeof body.upazila_en==="string"?body.upazila_en.trim().slice(0,120):"";
    if(!facilityName&&!doctorName)return fail("Enter a hospital or doctor name");
    if((facilityName&&facilityName.length<2)||(doctorName&&doctorName.length<2))return fail("Names must contain at least 2 characters");
    if(division&&!divisions.some(d=>d.name_en.toLowerCase()===division.toLowerCase()))return fail("Select a valid division");
    if(district&&(!division||!districts.some(d=>d.division_en.toLowerCase()===division.toLowerCase()&&d.name_en.toLowerCase()===district.toLowerCase())))return fail("Select a valid district for the chosen division");
    if(facilityName){
     const existingHospital=await env.DB.prepare("SELECT id FROM hospitals WHERE status!='archived' AND (lower(trim(name_en))=lower(trim(?)) OR lower(trim(name_bn))=lower(trim(?))) LIMIT 1").bind(facilityName,facilityName).first();
     if(existingHospital)hospitalId=existingHospital.id;
     else {hospitalId=crypto.randomUUID();await env.DB.prepare("INSERT INTO hospitals (id,name_bn,name_en,address_en,area_en,division_en,district_en,facility_type,source_url,status) VALUES (?,?,?,?,?,?,?,?,?,'draft')").bind(hospitalId,facilityName,facilityName,[upazila,district,division].filter(Boolean).join(", "),upazila||district,division||null,district||null,"Patient-submitted — unverified","patient-submitted").run();}
    }
    if(doctorName){
     const existingDoctor=await env.DB.prepare("SELECT id FROM doctors WHERE status!='archived' AND (lower(trim(name_en))=lower(trim(?)) OR lower(trim(name_bn))=lower(trim(?))) LIMIT 1").bind(doctorName,doctorName).first();
     if(existingDoctor)doctorId=existingDoctor.id;
     else {doctorId=crypto.randomUUID();await env.DB.prepare("INSERT INTO doctors (id,name_bn,name_en,title_en,qualifications_en,source_url,source_name,status) VALUES (?,?,?,?,?,?,?,'draft')").bind(doctorId,doctorName,doctorName,specialty||null,qualifications||null,"patient-submitted","Patient-submitted — unverified").run();}
     if(hospitalId){const link=await env.DB.prepare("SELECT doctor_id FROM doctor_hospitals WHERE doctor_id=? AND hospital_id=?").bind(doctorId,hospitalId).first();if(!link)await env.DB.prepare("INSERT INTO doctor_hospitals (doctor_id,hospital_id) VALUES (?,?)").bind(doctorId,hospitalId).run();}
    }
   }
   if((!doctorId&&!hospitalId)||(doctorId&&hospitalId&&!custom))return fail("Select exactly one doctor or hospital");
   if(!custom){const target=doctorId?await env.DB.prepare("SELECT id FROM doctors WHERE id=? AND status='published'").bind(doctorId).first():await env.DB.prepare("SELECT id FROM hospitals WHERE id=? AND status='published'").bind(hospitalId).first();if(!target)return fail("Selected profile was not found",404);}
   const duplicate=doctorId?await env.DB.prepare("SELECT id FROM reviews WHERE user_id=? AND doctor_id=? LIMIT 1").bind(user.id,doctorId).first():await env.DB.prepare("SELECT id FROM reviews WHERE user_id=? AND hospital_id=? LIMIT 1").bind(user.id,hospitalId).first();
   if(duplicate)return fail("You have already submitted a review for this profile",409);
   const id=crypto.randomUUID();
   await env.DB.prepare("INSERT INTO reviews (id,user_id,doctor_id,hospital_id,rating,title,body,visit_date,status) VALUES (?,?,?,?,?,?,?,?,'pending')").bind(id,user.id,doctorId||null,doctorId?null:(hospitalId||null),rating,title,reviewText,visitDate).run();
   if(photo)await env.DB.prepare("INSERT INTO review_photos (review_id,mime_type,photo_data) VALUES (?,?,?)").bind(id,photo.mime_type,photo.data).run();
   return json({message:"Review received and awaiting moderation",id,status:"pending",custom_profile:custom},201);
  }

  if(url.pathname==="/api/admin/setup"&&request.method==="POST"){
   if(!env.ADMIN_SETUP_KEY||request.headers.get("X-Admin-Setup-Key")!==env.ADMIN_SETUP_KEY)return fail("Admin setup is not authorized",403);
   const admins=await env.DB.prepare("SELECT COUNT(*) AS count FROM users WHERE role='admin'").first();
   if((admins?.count||0)>0)return fail("Admin account has already been initialized",409);
   const body=await request.json(),name=typeof body.name==="string"?body.name.trim().slice(0,100):"",email=typeof body.email==="string"?body.email.trim().toLowerCase().slice(0,160):"",password=typeof body.password==="string"?body.password:"";
   if(name.length<2||!/^\S+@\S+\.\S+$/.test(email)||password.length<12||password.length>128)return fail("Enter a name, valid email, and password of 12–128 characters");
   const existing=await env.DB.prepare("SELECT id FROM users WHERE email=?").bind(email).first();if(existing)return fail("An account with this email already exists",409);
   const id=crypto.randomUUID(),hash=await passwordHash(password);
   const created=await env.DB.prepare("INSERT INTO users (id,name,email,password_hash,role,status,email_verified_at) SELECT ?,?,?,?,'admin','active',CURRENT_TIMESTAMP WHERE NOT EXISTS (SELECT 1 FROM users WHERE role='admin')").bind(id,name,email,hash).run();
   if(!created.meta?.changes)return fail("Admin account has already been initialized",409);
   const session=await createAdminSession(id,env);return json({message:"Admin account initialized",user:{id,name,email,role:"admin"},...session},201);
  }
  if(url.pathname==="/api/admin/login"&&request.method==="POST"){
   if(!await rateLimit(request,env,"admin-login",10))return fail("Too many admin login attempts. Please try again later.",429);
   const body=await request.json(),email=typeof body.email==="string"?body.email.trim().toLowerCase():"",password=typeof body.password==="string"?body.password:"";
   const user=await env.DB.prepare("SELECT id,name,email,password_hash,role FROM users WHERE email=? AND status='active' AND role IN ('admin','moderator')").bind(email).first();
   if(!user||!await passwordMatches(password,user.password_hash))return fail("Email or password is incorrect",401);
   const session=await createAdminSession(user.id,env);return json({user:{id:user.id,name:user.name,email:user.email,role:user.role},...session});
  }
  if(url.pathname==="/api/admin/logout"&&request.method==="POST"){
   const token=(request.headers.get("Authorization")||"").replace(/^Bearer\s+/i,"").trim();if(token)await env.DB.prepare("DELETE FROM admin_sessions WHERE token_hash=?").bind(await digest(token)).run();return json({ok:true});
  }
  if(url.pathname.startsWith("/api/admin/")){
   const admin=await adminSession(request,env);if(!admin)return fail("Admin login required",401);
   if(url.pathname==="/api/admin/patients"&&request.method==="GET"){
    const search=(url.searchParams.get("search")||"").trim().slice(0,100),like="%"+search+"%";
    const {results}=await env.DB.prepare("SELECT u.id,u.name,u.email,u.phone,u.status,u.email_verified_at,u.created_at,u.updated_at,(SELECT COUNT(*) FROM reviews r WHERE r.user_id=u.id) AS review_count,(SELECT COUNT(*) FROM reviews r WHERE r.user_id=u.id AND r.status='pending') AS pending_reviews FROM users u WHERE u.role='user' AND (u.name LIKE ? OR u.email LIKE ?) ORDER BY u.created_at DESC LIMIT 300").bind(like,like).all();
    return json({data:results});
   }
   const patientAdminId=url.pathname.startsWith("/api/admin/patients/")?url.pathname.slice("/api/admin/patients/".length):"";
   if(patientAdminId&&request.method==="PATCH"){
    const body=await request.json(),status=body.status;
    if(!["active","suspended"].includes(status))return fail("Patient status must be active or suspended");
    const result=await env.DB.prepare("UPDATE users SET status=?,updated_at=CURRENT_TIMESTAMP WHERE id=? AND role='user'").bind(status,patientAdminId).run();
    if(!result.meta?.changes)return fail("Patient account not found",404);
    if(status==="suspended")await env.DB.prepare("DELETE FROM user_sessions WHERE user_id=?").bind(patientAdminId).run();
    return json({ok:true,id:patientAdminId,status});
   }
   if(url.pathname==="/api/admin/summary"&&request.method==="GET"){
    const rows=await env.DB.prepare("SELECT (SELECT COUNT(*) FROM doctors WHERE status='published') AS doctors,(SELECT COUNT(*) FROM hospitals WHERE status='published') AS hospitals,(SELECT COUNT(*) FROM reviews) AS reviews,(SELECT COUNT(*) FROM reviews WHERE status='pending') AS pending_reviews,(SELECT COUNT(*) FROM review_reports WHERE status='pending') AS pending_reports").first();return json({data:rows,user:admin});
   }
   const adminPhotoMatch=url.pathname.match(/^\/api\/admin\/reviews\/([a-f0-9-]+)\/photo$/i);
   if(adminPhotoMatch&&request.method==="GET"){
    const photo=await env.DB.prepare("SELECT p.mime_type,p.photo_data FROM review_photos p WHERE p.review_id=?").bind(adminPhotoMatch[1]).first();
    if(!photo)return fail("Photo not found",404);const bytes=Uint8Array.from(atob(photo.photo_data),c=>c.charCodeAt(0));return new Response(bytes,{headers:{"Content-Type":photo.mime_type,"Cache-Control":"private, max-age=60",...cors}});
   }
   if(url.pathname==="/api/admin/reviews"&&request.method==="GET"){
    const status=(url.searchParams.get("status")||"pending").trim();if(!["pending","approved","rejected","hidden","all"].includes(status))return fail("Invalid review status");
    const sql="SELECT r.id,r.doctor_id,r.hospital_id,r.rating,r.title,r.body,r.visit_date,r.status,r.created_at,COALESCE(d.name_en,h.name_en) AS profile_name,COALESCE(d.status,h.status) AS profile_status,COALESCE(d.title_en,'') AS profile_specialty,COALESCE(h.division_en,(SELECT hh.division_en FROM doctor_hospitals dh JOIN hospitals hh ON hh.id=dh.hospital_id WHERE dh.doctor_id=d.id ORDER BY dh.is_primary DESC LIMIT 1),'') AS division_en,COALESCE(h.district_en,(SELECT hh.district_en FROM doctor_hospitals dh JOIN hospitals hh ON hh.id=dh.hospital_id WHERE dh.doctor_id=d.id ORDER BY dh.is_primary DESC LIMIT 1),'') AS district_en,COALESCE(h.area_en,(SELECT hh.area_en FROM doctor_hospitals dh JOIN hospitals hh ON hh.id=dh.hospital_id WHERE dh.doctor_id=d.id ORDER BY dh.is_primary DESC LIMIT 1),'') AS area_en,EXISTS(SELECT 1 FROM review_photos p WHERE p.review_id=r.id) AS has_photo FROM reviews r LEFT JOIN doctors d ON d.id=r.doctor_id LEFT JOIN hospitals h ON h.id=r.hospital_id "+(status==="all"?"":"WHERE r.status=? ")+"ORDER BY r.created_at DESC LIMIT 200";
    const result=status==="all"?await env.DB.prepare(sql).all():await env.DB.prepare(sql).bind(status).all();return json({data:result.results});
   }
   const reviewMatch=url.pathname.match(/^\/api\/admin\/reviews\/([a-f0-9-]+)$/i);
   if(reviewMatch&&request.method==="PATCH"){
    const body=await request.json(),status=body.status,note=typeof body.moderation_note==="string"?body.moderation_note.trim().slice(0,1000):null;
    if(!["approved","rejected","hidden"].includes(status))return fail("Invalid moderation status");
    const result=await env.DB.prepare("UPDATE reviews SET status=?,moderation_note=?,moderated_by=?,moderated_at=CURRENT_TIMESTAMP,updated_at=CURRENT_TIMESTAMP WHERE id=?").bind(status,note,admin.id,reviewMatch[1]).run();
    if(!result.meta?.changes)return fail("Review not found",404);return json({ok:true,id:reviewMatch[1],status});
   }

   if(url.pathname==="/api/admin/doctors"&&request.method==="GET"){
    const search=(url.searchParams.get("search")||"").trim().slice(0,100),like="%"+search+"%";
    const result=await env.DB.prepare("SELECT id,name_bn,name_en,title_bn,title_en,qualifications_bn,qualifications_en,phone,email,consultation_fee,is_featured,status,registration_no,years_experience,source_url,source_name FROM doctors WHERE name_en LIKE ? OR name_bn LIKE ? ORDER BY name_en LIMIT 500").bind(like,like).all();return json({data:result.results});
   }
   if(url.pathname==="/api/admin/doctors"&&request.method==="POST"){
    const body=await request.json();
    const nameBn=typeof body.name_bn==="string"?body.name_bn.trim().slice(0,160):"";
    const nameEn=typeof body.name_en==="string"?body.name_en.trim().slice(0,160):"";
    if(!nameBn||!nameEn)return fail("Doctor name is required in Bangla and English");
    const hospitalId=typeof body.hospital_id==="string"?body.hospital_id.trim():"";
    if(hospitalId&&!await env.DB.prepare("SELECT id FROM hospitals WHERE id=?").bind(hospitalId).first())return fail("Selected hospital was not found",404);
    const fields=["title_bn","title_en","qualifications_bn","qualifications_en","phone","email","registration_no","source_url"];
    const values=Object.fromEntries(fields.map(k=>[k,typeof body[k]==="string"?body[k].trim().slice(0,1000):null]));
    const fee=body.consultation_fee===""||body.consultation_fee==null?null:Number(body.consultation_fee);
    const years=body.years_experience===""||body.years_experience==null?null:Number(body.years_experience);
    if(fee!==null&&(!Number.isFinite(fee)||fee<0))return fail("Invalid consultation fee");
    if(years!==null&&(!Number.isInteger(years)||years<0||years>100))return fail("Invalid years of experience");
    if(values.registration_no){const duplicateReg=await env.DB.prepare("SELECT id FROM doctors WHERE lower(trim(registration_no))=lower(trim(?)) LIMIT 1").bind(values.registration_no).first();if(duplicateReg)return fail("A doctor with this registration number is already listed.",409);}
    if(hospitalId){const duplicateName=await env.DB.prepare("SELECT d.id FROM doctors d JOIN doctor_hospitals dh ON dh.doctor_id=d.id WHERE dh.hospital_id=? AND (lower(trim(d.name_en))=lower(trim(?)) OR lower(trim(d.name_bn))=lower(trim(?))) LIMIT 1").bind(hospitalId,nameEn,nameBn).first();if(duplicateName)return fail("This doctor is already listed at the selected hospital.",409);}
    const id=crypto.randomUUID();
    await env.DB.prepare("INSERT INTO doctors (id,name_bn,name_en,title_bn,title_en,qualifications_bn,qualifications_en,phone,email,consultation_fee,years_experience,registration_no,source_url,status) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,'draft')").bind(id,nameBn,nameEn,values.title_bn,values.title_en,values.qualifications_bn,values.qualifications_en,values.phone,values.email,fee,years,values.registration_no,values.source_url).run();
    if(hospitalId)await env.DB.prepare("INSERT INTO doctor_hospitals (doctor_id,hospital_id,is_primary) VALUES (?,?,1)").bind(id,hospitalId).run();
    return json({ok:true,id,status:"draft"},201);
   }
   const doctorMatch=url.pathname.match(/^\/api\/admin\/doctors\/([a-f0-9-]+)$/i);
   if(doctorMatch&&request.method==="PATCH"){
    const allowed=["name_bn","name_en","title_bn","title_en","qualifications_bn","qualifications_en","phone","email","consultation_fee","is_featured","status","registration_no","years_experience","source_url"];
    const body=await request.json(),keys=Object.keys(body).filter(k=>allowed.includes(k));
    if(!keys.length)return fail("No editable doctor fields supplied");
    const currentDoctor=await env.DB.prepare("SELECT registration_no FROM doctors WHERE id=?").bind(doctorMatch[1]).first();
    if(!currentDoctor)return fail("Doctor not found",404);
    if(keys.includes("registration_no")){const nextReg=typeof body.registration_no==="string"?body.registration_no.trim():"";const currentReg=typeof currentDoctor.registration_no==="string"?currentDoctor.registration_no.trim():"";if(nextReg&&nextReg.toLowerCase()!==currentReg.toLowerCase()){const duplicateReg=await env.DB.prepare("SELECT id FROM doctors WHERE lower(trim(registration_no))=lower(trim(?)) AND id<>? LIMIT 1").bind(nextReg,doctorMatch[1]).first();if(duplicateReg)return fail("A doctor with this registration number is already listed.",409);}}
    const fields=[],values=[];
    for(const key of keys){let value=body[key];if(["is_featured"].includes(key))value=value?1:0;else if(["consultation_fee","years_experience"].includes(key)){value=value===""||value===null?null:Number(value);if(value!==null&&!Number.isFinite(value))return fail("Invalid number for "+key);}else if(value!==null&&typeof value!=="string")return fail("Invalid value for "+key);if(["status"].includes(key)&&!["published","draft","archived"].includes(value))return fail("Invalid status");fields.push(key+"=?");values.push(value);}
    fields.push("updated_at=CURRENT_TIMESTAMP");values.push(doctorMatch[1]);
    const exists=await env.DB.prepare("SELECT id FROM doctors WHERE id=?").bind(doctorMatch[1]).first();if(!exists)return fail("Doctor not found",404);await env.DB.prepare("UPDATE doctors SET "+fields.join(",")+" WHERE id=?").bind(...values).run();return json({ok:true,id:doctorMatch[1]});
   }
   if(url.pathname==="/api/admin/hospitals"&&request.method==="GET"){
    const search=(url.searchParams.get("search")||"").trim().slice(0,100),like="%"+search+"%";
    const result=await env.DB.prepare("SELECT id,name_bn,name_en,address_bn,address_en,area_bn,area_en,division_bn,division_en,district_en,facility_type,phone,email,website,image_url,is_featured,status,source_url FROM hospitals WHERE name_en LIKE ? OR name_bn LIKE ? ORDER BY name_en LIMIT 200").bind(like,like).all();return json({data:result.results});
   }
   if(url.pathname==="/api/admin/hospitals"&&request.method==="POST"){
    const body=await request.json();
    const nameBn=typeof body.name_bn==="string"?body.name_bn.trim().slice(0,160):"";
    const nameEn=typeof body.name_en==="string"?body.name_en.trim().slice(0,160):"";
    if(!nameBn||!nameEn)return fail("Hospital name is required in Bangla and English");
    const fields=["address_bn","address_en","area_bn","area_en","division_bn","division_en","phone","email","website","image_url","source_url"];
    const values=fields.map(k=>typeof body[k]==="string"?body[k].trim().slice(0,1000):null);
    const duplicate=await env.DB.prepare("SELECT id FROM hospitals WHERE lower(name_en)=lower(?) OR lower(name_bn)=lower(?) LIMIT 1").bind(nameEn,nameBn).first();if(duplicate)return fail("This hospital is already listed. Edit the existing record instead.",409);
    const id=crypto.randomUUID();
    await env.DB.prepare("INSERT INTO hospitals (id,name_bn,name_en,address_bn,address_en,area_bn,area_en,division_bn,division_en,phone,email,website,image_url,source_url,status) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?, 'draft')").bind(id,nameBn,nameEn,...values).run();
    return json({ok:true,id,status:"draft"},201);
   }
   const hospitalMatch=url.pathname.match(/^\/api\/admin\/hospitals\/([a-f0-9-]+)$/i);
   if(hospitalMatch&&request.method==="PATCH"){
    const allowed=["name_bn","name_en","address_bn","address_en","area_bn","area_en","division_bn","division_en","phone","email","website","image_url","is_featured","status","source_url"];
    const body=await request.json(),keys=Object.keys(body).filter(k=>allowed.includes(k));
    if(!keys.length)return fail("No editable hospital fields supplied");
    const currentHospital=await env.DB.prepare("SELECT name_bn,name_en FROM hospitals WHERE id=?").bind(hospitalMatch[1]).first();
    if(!currentHospital)return fail("Hospital not found",404);
    const nextHospitalNameEn=typeof body.name_en==="string"?body.name_en.trim():currentHospital.name_en;
    const nextHospitalNameBn=typeof body.name_bn==="string"?body.name_bn.trim():currentHospital.name_bn;
    const duplicateHospital=await env.DB.prepare("SELECT id FROM hospitals WHERE id<>? AND (lower(trim(name_en))=lower(trim(?)) OR lower(trim(name_bn))=lower(trim(?))) LIMIT 1").bind(hospitalMatch[1],nextHospitalNameEn,nextHospitalNameBn).first();
    if(duplicateHospital)return fail("This hospital is already listed. Edit the existing record instead.",409);
    const fields=[],values=[];
    for(const key of keys){let value=body[key];if(key==="is_featured")value=value?1:0;else if(value!==null&&typeof value!=="string")return fail("Invalid value for "+key);if(key==="status"&&!["published","draft","archived"].includes(value))return fail("Invalid status");fields.push(key+"=?");values.push(value);}
    fields.push("updated_at=CURRENT_TIMESTAMP");values.push(hospitalMatch[1]);
    const exists=await env.DB.prepare("SELECT id FROM hospitals WHERE id=?").bind(hospitalMatch[1]).first();if(!exists)return fail("Hospital not found",404);await env.DB.prepare("UPDATE hospitals SET "+fields.join(",")+" WHERE id=?").bind(...values).run();return json({ok:true,id:hospitalMatch[1]});
   }

   if(url.pathname==="/api/admin/reports"&&request.method==="GET"){
    const status=(url.searchParams.get("status")||"pending").trim();if(!["pending","reviewed","dismissed","all"].includes(status))return fail("Invalid report status");
    const sql="SELECT rr.id,rr.review_id,rr.reason,rr.details,rr.status,rr.created_at,r.body AS review_body,r.rating,COALESCE(d.name_en,h.name_en) AS profile_name FROM review_reports rr JOIN reviews r ON r.id=rr.review_id LEFT JOIN doctors d ON d.id=r.doctor_id LEFT JOIN hospitals h ON h.id=r.hospital_id "+(status==="all"?"":"WHERE rr.status=? ")+"ORDER BY rr.created_at DESC LIMIT 200";
    const result=status==="all"?await env.DB.prepare(sql).all():await env.DB.prepare(sql).bind(status).all();return json({data:result.results});
   }
   const reportMatch=url.pathname.match(/^\/api\/admin\/reports\/([a-f0-9-]+)$/i);
   if(reportMatch&&request.method==="PATCH"){
    const body=await request.json(),status=body.status;if(!["reviewed","dismissed"].includes(status))return fail("Invalid report status");
    const result=await env.DB.prepare("UPDATE review_reports SET status=?,handled_by=?,handled_at=CURRENT_TIMESTAMP WHERE id=?").bind(status,admin.id,reportMatch[1]).run();
    if(!result.meta?.changes)return fail("Report not found",404);return json({ok:true,id:reportMatch[1],status});
   }
   return fail("Not found",404);
  }

  if(url.pathname==="/api/reports"&&request.method==="POST"){
   const body=await request.json(),reviewId=typeof body.review_id==="string"?body.review_id.trim():"",reason=body.reason;if(!reviewId||!["misleading","inappropriate","other"].includes(reason))return fail("A valid review_id and reason are required");
   const exists=await env.DB.prepare("SELECT id FROM reviews WHERE id=? AND status='approved'").bind(reviewId).first();if(!exists)return fail("Review not found",404);if(!await writeLimit(request,env))return fail("Too many submissions. Please try again later.",429);
   const id=crypto.randomUUID();await env.DB.prepare("INSERT INTO review_reports (id,review_id,reason,details) VALUES (?,?,?,?)").bind(id,reviewId,reason,typeof body.details==="string"?body.details.trim().slice(0,1000):null).run();return json({message:"Report received",id,status:"pending"},201);
  }
  return fail("Not found",404);
 }catch(error){if(error instanceof SyntaxError)return fail("Invalid JSON request body",400);console.error(JSON.stringify({event:"api_error",path:url.pathname,message:String(error)}));return fail("Internal server error",500);}
}};