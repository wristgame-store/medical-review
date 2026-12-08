-- Batch 2: normalize Dhaka neighborhood labels using explicit address evidence,
-- suppress a verified duplicate National Heart Foundation record with no linked reviews/doctors,
-- and add independently verified hospitals/clinics missing from the current directory.

UPDATE hospitals SET status='draft'
WHERE id='dghs-28471' AND status='published';

UPDATE hospitals
SET
 area_en=CASE
  WHEN lower(coalesce(address_en,'')) LIKE '%abdullahpur%' THEN 'Abdullahpur'
  WHEN lower(coalesce(address_en,'')) LIKE '%turag%' THEN 'Turag'
  WHEN lower(coalesce(address_en,'')) LIKE '%rupnagar%' THEN 'Rupnagar'
  WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-07%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 7%' OR ((lower(coalesce(address_en,'')) LIKE '%section-07%' OR lower(coalesce(address_en,'')) LIKE '%section # 07%' OR lower(coalesce(address_en,'')) LIKE '%section 7%') AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'Mirpur 7'
  WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-10%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 10%' OR lower(name_en) LIKE '%al-helal%specialized%' THEN 'Mirpur 10'
  WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-11%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 11%' OR ((lower(coalesce(address_en,'')) LIKE '%section-11%' OR lower(coalesce(address_en,'')) LIKE '%section # 11%' OR lower(coalesce(address_en,'')) LIKE '%section 11%') AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'Mirpur 11'
  WHEN lower(name_en) LIKE '%mirpur 12 branch%' OR lower(coalesce(address_en,'')) LIKE '%mirpur-12%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 12%' OR ((lower(coalesce(address_en,'')) LIKE '%section-12%' OR lower(coalesce(address_en,'')) LIKE '%section # 12%' OR lower(coalesce(address_en,'')) LIKE '%section 12%') AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'Mirpur 12'
  WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-13%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 13%' OR (lower(coalesce(address_en,'')) LIKE '%section 17%' AND lower(coalesce(address_en,'')) LIKE '%old-13%') THEN 'Mirpur 13'
  WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-14%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 14%' OR ((lower(coalesce(address_en,'')) LIKE '%section-14%' OR lower(coalesce(address_en,'')) LIKE '%section # 14%' OR lower(coalesce(address_en,'')) LIKE '%section 14%') AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'Mirpur 14'
  WHEN lower(coalesce(address_en,'')) LIKE '%darus salam%' OR lower(coalesce(address_en,'')) LIKE '%darussalam%' THEN 'Darus Salam'
  WHEN lower(coalesce(address_en,'')) LIKE '%shewrapara%' THEN 'Shewrapara'
  WHEN lower(coalesce(address_en,'')) LIKE '%kazipara%' THEN 'Kazipara'
  WHEN lower(coalesce(address_en,'')) LIKE '%ibrahimpur%' THEN 'Ibrahimpur'
  WHEN lower(coalesce(address_en,'')) LIKE '%paikpara%' THEN 'Paikpara'
  WHEN lower(coalesce(address_en,'')) LIKE '%gabtoli%' THEN 'Gabtoli'
  WHEN lower(coalesce(address_en,'')) LIKE '%bhasantek%' OR lower(coalesce(address_en,'')) LIKE '%vashantek%' OR lower(coalesce(address_en,'')) LIKE '%bhasan tek%' THEN 'Bhasan Tek'
  WHEN lower(coalesce(address_en,'')) LIKE '%kafrul%' THEN 'Kafrul'
  WHEN lower(coalesce(address_en,'')) LIKE '%cantonment%' OR lower(coalesce(address_en,'')) LIKE '%dhaka cantt%' THEN 'Cantonment'
  WHEN lower(coalesce(address_en,'')) LIKE '%pallabi%' THEN 'Pallabi'
  WHEN lower(coalesce(address_en,'')) LIKE '%shah ali%' THEN 'Shah Ali'
  WHEN lower(coalesce(address_en,'')) LIKE '%uttara%' OR area_en IN ('Uttara  Paschim','Uttara  Purba') THEN 'Uttara'
  ELSE area_en END,
 area_bn=CASE
  WHEN lower(coalesce(address_en,'')) LIKE '%abdullahpur%' THEN 'আব্দুল্লাহপুর'
  WHEN lower(coalesce(address_en,'')) LIKE '%turag%' THEN 'তুরাগ'
  WHEN lower(coalesce(address_en,'')) LIKE '%rupnagar%' THEN 'রূপনগর'
  WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-07%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 7%' OR ((lower(coalesce(address_en,'')) LIKE '%section-07%' OR lower(coalesce(address_en,'')) LIKE '%section # 07%' OR lower(coalesce(address_en,'')) LIKE '%section 7%') AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'মিরপুর ৭'
  WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-10%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 10%' OR lower(name_en) LIKE '%al-helal%specialized%' THEN 'মিরপুর ১০'
  WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-11%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 11%' OR ((lower(coalesce(address_en,'')) LIKE '%section-11%' OR lower(coalesce(address_en,'')) LIKE '%section # 11%' OR lower(coalesce(address_en,'')) LIKE '%section 11%') AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'মিরপুর ১১'
  WHEN lower(name_en) LIKE '%mirpur 12 branch%' OR lower(coalesce(address_en,'')) LIKE '%mirpur-12%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 12%' OR ((lower(coalesce(address_en,'')) LIKE '%section-12%' OR lower(coalesce(address_en,'')) LIKE '%section # 12%' OR lower(coalesce(address_en,'')) LIKE '%section 12%') AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'মিরপুর ১২'
  WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-13%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 13%' OR (lower(coalesce(address_en,'')) LIKE '%section 17%' AND lower(coalesce(address_en,'')) LIKE '%old-13%') THEN 'মিরপুর ১৩'
  WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-14%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 14%' OR ((lower(coalesce(address_en,'')) LIKE '%section-14%' OR lower(coalesce(address_en,'')) LIKE '%section # 14%' OR lower(coalesce(address_en,'')) LIKE '%section 14%') AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'মিরপুর ১৪'
  WHEN lower(coalesce(address_en,'')) LIKE '%darus salam%' OR lower(coalesce(address_en,'')) LIKE '%darussalam%' THEN 'দারুস সালাম'
  WHEN lower(coalesce(address_en,'')) LIKE '%shewrapara%' THEN 'শেওড়াপাড়া'
  WHEN lower(coalesce(address_en,'')) LIKE '%kazipara%' THEN 'কাজীপাড়া'
  WHEN lower(coalesce(address_en,'')) LIKE '%ibrahimpur%' THEN 'ইব্রাহিমপুর'
  WHEN lower(coalesce(address_en,'')) LIKE '%paikpara%' THEN 'পাইকপাড়া'
  WHEN lower(coalesce(address_en,'')) LIKE '%gabtoli%' THEN 'গাবতলী'
  WHEN lower(coalesce(address_en,'')) LIKE '%bhasantek%' OR lower(coalesce(address_en,'')) LIKE '%vashantek%' OR lower(coalesce(address_en,'')) LIKE '%bhasan tek%' THEN 'ভাষানটেক'
  WHEN lower(coalesce(address_en,'')) LIKE '%kafrul%' THEN 'কাফরুল'
  WHEN lower(coalesce(address_en,'')) LIKE '%cantonment%' OR lower(coalesce(address_en,'')) LIKE '%dhaka cantt%' THEN 'ক্যান্টনমেন্ট'
  WHEN lower(coalesce(address_en,'')) LIKE '%pallabi%' THEN 'পল্লবী'
  WHEN lower(coalesce(address_en,'')) LIKE '%shah ali%' THEN 'শাহ আলী'
  WHEN lower(coalesce(address_en,'')) LIKE '%uttara%' OR area_en IN ('Uttara  Paschim','Uttara  Purba') THEN 'উত্তরা'
  ELSE area_bn END
WHERE district_en='Dhaka' AND status='published'
AND (area_en IN ('Mirpur','Pallabi','Rupnagar','Kafrul','Bhasan Tek','Cantonment','Shah Ali','Turag','Uttara  Paschim','Uttara  Purba')
 OR lower(coalesce(address_en,'')) LIKE '%abdullahpur%'
 OR lower(coalesce(address_en,'')) LIKE '%shewrapara%'
 OR lower(coalesce(address_en,'')) LIKE '%kazipara%'
 OR lower(coalesce(address_en,'')) LIKE '%ibrahimpur%'
 OR lower(coalesce(address_en,'')) LIKE '%paikpara%'
 OR lower(coalesce(address_en,'')) LIKE '%gabtoli%'
 OR lower(coalesce(address_en,'')) LIKE '%darus salam%'
 OR lower(coalesce(address_en,'')) LIKE '%darussalam%');

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,website,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch2-smc-darus-salam','এসএমসি ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, দারুস সালাম','SMC Diagnostic and Consultation Centre, Darus Salam','59/C, Darus Salam, Mirpur Road, Dhaka-1216','দারুস সালাম','Darus Salam','01770-799105; 01770-799106',NULL,'https://www.smc-bd.org/','Clinic / Diagnostic Center','Dhaka','Dhaka','https://www.smc-bd.org/smc-diagnostic-and-consultation-centre-darus-salam','2026-12-08','published') ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,website,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch2-omnicare-shewrapara','ওমনিকেয়ার ডায়াগনস্টিক লিমিটেড','Omnicare Diagnostic Limited','220/A, Begum Rokeya Avenue, Shewrapara, Dhaka-1207 (Metro Pillar 324)','শেওড়াপাড়া','Shewrapara','09666-642273; 01761-901900','info@omnicarebd.com','https://www.omnicarebd.com/','Consultancy & Diagnostic Center','Dhaka','Dhaka','https://www.omnicarebd.com/','2026-12-08','published') ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,website,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch2-generic-healthcare-kazipara','জেনেরিক হেলথকেয়ার লিমিটেড','Generic Healthcare Ltd','839, Begum Rokeya Sarani, Kazipara, Mirpur, Dhaka-1216','কাজীপাড়া','Kazipara','01897-608989',NULL,'https://generichealthbd.com/','Consultancy & Diagnostic Center','Dhaka','Dhaka','https://generichealthbd.com/','2026-12-08','published') ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,website,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch2-siraj-khaleda-cantonment','সিরাজ-খালেদা মেমোরিয়াল ক্যান্টনমেন্ট বোর্ড জেনারেল হাসপাতাল','Siraj-Khaleda Memorial Cantonment Board General Hospital','1206, Road No. 04, Dhaka Cantonment, Dhaka','ক্যান্টনমেন্ট','Cantonment','01769-053199; 02-8715871',NULL,'https://www.siraj-khaledatrust.org/health/','General Hospital','Dhaka','Dhaka','https://www.siraj-khaledatrust.org/health/','2026-12-08','published') ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,website,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch2-delta-hospital-uttara','ডেল্টা হাসপাতাল লিমিটেড (উত্তরা শাখা)','Delta Hospital Limited (Uttara Branch)','Plot No. 21, Sector 08, Abdullahpur, Uttara, Dhaka-1230','আব্দুল্লাহপুর','Abdullahpur','01897-672034; 01787-661376',NULL,NULL,'Private Hospital / Clinic','Dhaka','Dhaka','https://www.nrbislamiclife.com/NetworkHospital','2026-12-08','published') ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,website,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch2-chokher-seba-ibrahimpur','চোখের সেবা হাসপাতাল লিমিটেড','Chokher Seba Hospital Ltd','283, Kachukhet Main Road, Mousumi Bhuiyan Plaza, 5th Floor, Ibrahimpur, Dhaka-1206','ইব্রাহিমপুর','Ibrahimpur','01332-832540; 01332-832541','info@chokherseba.com','https://www.chokhershebahospitalltd.com/','Eye Hospital','Dhaka','Dhaka','https://www.chokhershebahospitalltd.com/services/cataract-phaco-surgery','2026-12-08','published') ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,website,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch2-rongdhonu-pallabi','রংধনু হাসপাতাল (আরবান হাসপাতাল)','Rongdhonu Hospital (Urban Hospital)','1, Road No. 1, Pallabi, Dhaka-1216','পল্লবী','Pallabi','01743-538485',NULL,NULL,'Hospital','Dhaka','Dhaka','https://www.samastabyabasa.com/rongdhonu-hospital-urban-hospital-01743-538485','2026-12-08','published') ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,website,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch2-arya-diagnostic-bhasantek','আর্য ডায়াগনস্টিক অ্যান্ড ক্লিনিক','Arya Diagnostic & Clinic','256, East Vashantek, Dhaka-1206','ভাষানটেক','Bhasan Tek',NULL,NULL,NULL,'Clinic','Dhaka','Dhaka',NULL,'2026-12-08','published') ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,website,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch2-porisheba-paikpara','পরিষেবা হেলথকেয়ার','Porisheba Healthcare','471, South Paikpara Main Road, Dhaka-1216','পাইকপাড়া','Paikpara',NULL,NULL,NULL,'Medical Center','Dhaka','Dhaka',NULL,'2026-12-08','published') ON CONFLICT(id) DO NOTHING;
