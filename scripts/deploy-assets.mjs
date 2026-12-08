import { createHash } from "node:crypto";
import { readdir, readFile } from "node:fs/promises";
import path from "node:path";

const accountId = process.env.CLOUDFLARE_ACCOUNT_ID || "58acf9a8aef0ad1171941b8974e73bbe";
const apiToken = process.env.CLOUDFLARE_API_TOKEN;
const workerName = process.env.DOC_RATING_WORKER_NAME || "docrating";
const root = path.resolve("dist");
if (!accountId || !apiToken) throw new Error("Cloudflare account credentials are missing from GitHub Actions secrets.");

const mime = (file) => ({
  ".html":"text/html; charset=utf-8",".css":"text/css; charset=utf-8",".js":"application/javascript; charset=utf-8",
  ".json":"application/json; charset=utf-8",".svg":"image/svg+xml",".png":"image/png",".jpg":"image/jpeg",
  ".jpeg":"image/jpeg",".webp":"image/webp",".ico":"image/x-icon",".woff":"font/woff",".woff2":"font/woff2",
  ".txt":"text/plain; charset=utf-8"
}[path.extname(file).toLowerCase()] || "application/octet-stream");

async function walk(dir) {
  const entries = await readdir(dir,{withFileTypes:true});
  const files=[];
  for (const entry of entries) {
    const full=path.join(dir,entry.name);
    if(entry.isDirectory()) files.push(...await walk(full));
    else files.push(full);
  }
  return files;
}
async function api(url, options={}) {
  const response=await fetch("https://api.cloudflare.com/client/v4"+url,{
    ...options,
    headers:{Authorization:"Bearer "+apiToken,...(options.headers||{})}
  });
  const body=await response.json().catch(()=>({}));
  if(!response.ok||body.success===false) throw new Error("Cloudflare API "+response.status+": "+JSON.stringify(body.errors||body));
  return body;
}

const files=await walk(root);
const manifest={};
const byHash=new Map();
for(const file of files){
  const bytes=await readFile(file);
  const hash=createHash("md5").update(bytes).digest("hex");
  const relative="/"+path.relative(root,file).split(path.sep).join("/");
  manifest[relative]={hash,size:bytes.length};
  byHash.set(hash,{bytes,type:mime(file)});
}
console.log("Registering "+files.length+" static assets...");
const session=await api("/accounts/"+accountId+"/workers/scripts/"+workerName+"/assets-upload-session",{
  method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({manifest})
});
let completion=session.result.jwt;
for(const bucket of session.result.buckets||[]){
  const form=new FormData();
  for(const hash of bucket){
    const item=byHash.get(hash);
    form.append(hash,new Blob([item.bytes.toString("base64")],{type:item.type}),hash);
  }
  const uploaded=await api("/accounts/"+accountId+"/workers/assets/upload?base64=true",{
    method:"POST",headers:{Authorization:"Bearer "+session.result.jwt},body:form
  });
  if(uploaded.result?.jwt) completion=uploaded.result.jwt;
}
if(!completion) throw new Error("Cloudflare did not return an asset completion token.");

const metadata={
  main_module:"worker.js",
  compatibility_date:"2026-12-06",
  assets:{jwt:completion,config:{not_found_handling:"single-page-application"}},
  bindings:[{name:"ASSETS",type:"assets"}]
};
const form=new FormData();
form.append("metadata",new Blob([JSON.stringify(metadata)],{type:"application/json"}));
form.append("worker.js",new Blob([
  'export default { async fetch(request, env) { return env.ASSETS.fetch(request); } };'
],{type:"application/javascript+module"}),"worker.js");
console.log("Deploying "+workerName+"...");
await api("/accounts/"+accountId+"/workers/scripts/"+workerName,{method:"PUT",body:form});
await api("/accounts/"+accountId+"/workers/scripts/"+workerName+"/subdomain",{
  method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({enabled:true,previews_enabled:true})
});
console.log("DocRating deployed to https://"+workerName+".<your-workers-subdomain>.workers.dev");
