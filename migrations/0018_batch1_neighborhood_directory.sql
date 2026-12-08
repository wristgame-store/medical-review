-- Batch 1: normalize Dhaka neighborhood labels using explicit address evidence,
-- and add independently sourced facilities not already present in the DGHS import.
-- Missing phone/address fields are intentionally left NULL.

UPDATE hospitals
SET
  area_en = CASE
    WHEN lower(coalesce(address_en,'')) LIKE '%shyamoli%' THEN 'Shyamoli'
    WHEN lower(coalesce(address_en,'')) LIKE '%shekhertek%' OR lower(coalesce(address_en,'')) LIKE '%sheikhertak%' THEN 'Shekhertek'
    WHEN lower(coalesce(address_en,'')) LIKE '%lalmatia%' THEN 'Lalmatia'
    WHEN lower(coalesce(address_en,'')) LIKE '%zigatola%' OR lower(coalesce(address_en,'')) LIKE '%jigatola%' THEN 'Jigatola'
    WHEN lower(coalesce(address_en,'')) LIKE '%kallyanpur%' THEN 'Kallyanpur'
    WHEN lower(coalesce(address_en,'')) LIKE '%hazaribagh%' OR lower(coalesce(address_en,'')) LIKE '%hazaribag%' THEN 'Hazaribagh'
    WHEN lower(coalesce(address_en,'')) LIKE '%elephant road%' THEN 'Elephant Road'
    WHEN lower(coalesce(address_en,'')) LIKE '%new market%' THEN 'New Market'
    WHEN lower(coalesce(address_en,'')) LIKE '%shukrabad%' THEN 'Shukrabad'
    WHEN lower(coalesce(address_en,'')) LIKE '%kathalbagan%' THEN 'Kathalbagan'
    WHEN lower(coalesce(address_en,'')) LIKE '%asad gate%' OR lower(coalesce(address_en,'')) LIKE '%asadgate%' THEN 'Asad Gate'
    WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-1%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 1%' OR lower(coalesce(address_en,'')) LIKE '%section-1, mirpur%' OR lower(coalesce(address_en,'')) LIKE '%section 1, mirpur%' THEN 'Mirpur 1'
    WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-2%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 2%' OR lower(coalesce(address_en,'')) LIKE '%section-2, mirpur%' OR lower(coalesce(address_en,'')) LIKE '%section 2, mirpur%' THEN 'Mirpur 2'
    WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-6%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 6%' OR (lower(coalesce(address_en,'')) LIKE '%section-6%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%') OR (lower(coalesce(address_en,'')) LIKE '%section 6%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'Mirpur 6'
    WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-7%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 7%' OR (lower(coalesce(address_en,'')) LIKE '%section-7%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%') OR (lower(coalesce(address_en,'')) LIKE '%section 7%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'Mirpur 7'
    WHEN lower(coalesce(address_en,'')) LIKE '%basila%' OR lower(coalesce(address_en,'')) LIKE '%bashila%' OR lower(coalesce(address_en,'')) LIKE '%bosila%' THEN 'Basila'
    WHEN lower(coalesce(address_en,'')) LIKE '%mohammadpur%' THEN 'Mohammadpur'
    WHEN lower(coalesce(address_en,'')) LIKE '%dhanmondi%' THEN 'Dhanmondi'
    WHEN lower(coalesce(address_en,'')) LIKE '%kalabagan%' THEN 'Kalabagan'
    WHEN lower(coalesce(address_en,'')) LIKE '%adabor%' THEN 'Adabor'
    ELSE area_en
  END,
  area_bn = CASE
    WHEN lower(coalesce(address_en,'')) LIKE '%shyamoli%' THEN 'শ্যামলী'
    WHEN lower(coalesce(address_en,'')) LIKE '%shekhertek%' OR lower(coalesce(address_en,'')) LIKE '%sheikhertak%' THEN 'শেখেরটেক'
    WHEN lower(coalesce(address_en,'')) LIKE '%lalmatia%' THEN 'লালমাটিয়া'
    WHEN lower(coalesce(address_en,'')) LIKE '%zigatola%' OR lower(coalesce(address_en,'')) LIKE '%jigatola%' THEN 'জিগাতলা'
    WHEN lower(coalesce(address_en,'')) LIKE '%kallyanpur%' THEN 'কল্যাণপুর'
    WHEN lower(coalesce(address_en,'')) LIKE '%hazaribagh%' OR lower(coalesce(address_en,'')) LIKE '%hazaribag%' THEN 'হাজারীবাগ'
    WHEN lower(coalesce(address_en,'')) LIKE '%elephant road%' THEN 'এলিফ্যান্ট রোড'
    WHEN lower(coalesce(address_en,'')) LIKE '%new market%' THEN 'নিউমার্কেট'
    WHEN lower(coalesce(address_en,'')) LIKE '%shukrabad%' THEN 'শুক্রাবাদ'
    WHEN lower(coalesce(address_en,'')) LIKE '%kathalbagan%' THEN 'কাঁঠালবাগান'
    WHEN lower(coalesce(address_en,'')) LIKE '%asad gate%' OR lower(coalesce(address_en,'')) LIKE '%asadgate%' THEN 'আসাদগেট'
    WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-1%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 1%' OR lower(coalesce(address_en,'')) LIKE '%section-1, mirpur%' OR lower(coalesce(address_en,'')) LIKE '%section 1, mirpur%' THEN 'মিরপুর ১'
    WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-2%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 2%' OR lower(coalesce(address_en,'')) LIKE '%section-2, mirpur%' OR lower(coalesce(address_en,'')) LIKE '%section 2, mirpur%' THEN 'মিরপুর ২'
    WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-6%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 6%' OR (lower(coalesce(address_en,'')) LIKE '%section-6%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%') OR (lower(coalesce(address_en,'')) LIKE '%section 6%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'মিরপুর ৬'
    WHEN lower(coalesce(address_en,'')) LIKE '%mirpur-7%' OR lower(coalesce(address_en,'')) LIKE '%mirpur 7%' OR (lower(coalesce(address_en,'')) LIKE '%section-7%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%') OR (lower(coalesce(address_en,'')) LIKE '%section 7%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%') THEN 'মিরপুর ৭'
    WHEN lower(coalesce(address_en,'')) LIKE '%basila%' OR lower(coalesce(address_en,'')) LIKE '%bashila%' OR lower(coalesce(address_en,'')) LIKE '%bosila%' THEN 'বসিলা'
    WHEN lower(coalesce(address_en,'')) LIKE '%mohammadpur%' THEN 'মোহাম্মদপুর'
    WHEN lower(coalesce(address_en,'')) LIKE '%dhanmondi%' THEN 'ধানমন্ডি'
    WHEN lower(coalesce(address_en,'')) LIKE '%kalabagan%' THEN 'কলাবাগান'
    WHEN lower(coalesce(address_en,'')) LIKE '%adabor%' THEN 'আদাবর'
    ELSE area_bn
  END
WHERE district_en='Dhaka'
  AND status='published'
  AND (
    lower(coalesce(address_en,'')) LIKE '%shyamoli%'
    OR lower(coalesce(address_en,'')) LIKE '%shekhertek%'
    OR lower(coalesce(address_en,'')) LIKE '%sheikhertak%'
    OR lower(coalesce(address_en,'')) LIKE '%lalmatia%'
    OR lower(coalesce(address_en,'')) LIKE '%zigatola%'
    OR lower(coalesce(address_en,'')) LIKE '%jigatola%'
    OR lower(coalesce(address_en,'')) LIKE '%kallyanpur%'
    OR lower(coalesce(address_en,'')) LIKE '%hazaribagh%'
    OR lower(coalesce(address_en,'')) LIKE '%hazaribag%'
    OR lower(coalesce(address_en,'')) LIKE '%elephant road%'
    OR lower(coalesce(address_en,'')) LIKE '%new market%'
    OR lower(coalesce(address_en,'')) LIKE '%shukrabad%'
    OR lower(coalesce(address_en,'')) LIKE '%kathalbagan%'
    OR lower(coalesce(address_en,'')) LIKE '%asad gate%'
    OR lower(coalesce(address_en,'')) LIKE '%asadgate%'
    OR lower(coalesce(address_en,'')) LIKE '%mirpur-1%'
    OR lower(coalesce(address_en,'')) LIKE '%mirpur 1%'
    OR lower(coalesce(address_en,'')) LIKE '%section-1, mirpur%'
    OR lower(coalesce(address_en,'')) LIKE '%section 1, mirpur%'
    OR lower(coalesce(address_en,'')) LIKE '%mirpur-2%'
    OR lower(coalesce(address_en,'')) LIKE '%mirpur 2%'
    OR lower(coalesce(address_en,'')) LIKE '%section-2, mirpur%'
    OR lower(coalesce(address_en,'')) LIKE '%section 2, mirpur%'
    OR lower(coalesce(address_en,'')) LIKE '%mirpur-6%'
    OR lower(coalesce(address_en,'')) LIKE '%mirpur 6%'
    OR (lower(coalesce(address_en,'')) LIKE '%section-6%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%')
    OR (lower(coalesce(address_en,'')) LIKE '%section 6%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%')
    OR lower(coalesce(address_en,'')) LIKE '%mirpur-7%'
    OR lower(coalesce(address_en,'')) LIKE '%mirpur 7%'
    OR (lower(coalesce(address_en,'')) LIKE '%section-7%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%')
    OR (lower(coalesce(address_en,'')) LIKE '%section 7%' AND lower(coalesce(address_en,'')) LIKE '%mirpur%')
    OR lower(coalesce(address_en,'')) LIKE '%basila%'
    OR lower(coalesce(address_en,'')) LIKE '%bashila%'
    OR lower(coalesce(address_en,'')) LIKE '%bosila%'
  );

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch1-matador-diagnostic-wellness','ম্যাটাডোর ডায়াগনস্টিক অ্যান্ড ওয়েলনেস সেন্টার লিমিটেড','Matador Diagnostic & Wellness Centre Limited','75 Nawabganj Road, Hazaribagh, Dhaka-1205','হাজারীবাগ','Hazaribagh','01713-556868','mdwcl@matadorbd.com','Private Hospital / Clinic','Dhaka','Dhaka','https://sasthyaseba.com/hospitals/matador-diagnostic-wellness-centre-limited/contact','2026-12-08','published')
ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch1-city-health-services','সিটি হেলথ সার্ভিসেস লিমিটেড','City Health Services Ltd','772/1-A, Basila Road (Near Mour Vila), Mohammadpur, Dhaka-1207','বসিলা','Basila',NULL,'chl@hislbd.com','Private Hospital / Clinic','Dhaka','Dhaka','https://daktare.com/hospital/1415','2026-12-08','published')
ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch1-albironi-hospital','আলবিরনি হাসপাতাল','Albironi Hospital','247/12 Bosila Road, Katasur, Mohammadpur, Dhaka-1207','বসিলা','Basila',NULL,NULL,'Private Hospital / Clinic','Dhaka','Dhaka','https://www.dialbd.com/chartered-life-insurance-customer-care-no','2026-12-08','published')
ON CONFLICT(id) DO NOTHING;

INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch1-uk-physiotherapy-rehab','ইউকে ফিজিওথেরাপি অ্যান্ড রিহ্যাবিলিটেশন সেন্টার','UK Physiotherapy & Rehabilitation Centre','House 28, Road 9, Shekhertek, PC Culture Housing, Mohammadpur, Dhaka-1207','শেখেরটেক','Shekhertek','01712-522215; 01770-951002',NULL,'Clinic','Dhaka','Dhaka','https://www.samastabyabasa.com/uk-physiotherapy-rehabilitation-centre-01712-522215','2026-12-08','published')
ON CONFLICT(id) DO NOTHING;


-- Kathalbagan clinic confirmed by a DGHS-published 2024 service-facility list.
INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch1-surjer-hashi-kathalbagan','সূর্যের হাসি ক্লিনিক, কাঠালবাগান','Surjer Hashi Clinic, Kathalbagan','233/4, Free School Street, Kathalbagan, Dhaka-1205','কাঁঠালবাগান','Kathalbagan','02-9658965; 01913-842090',NULL,'Clinic','Dhaka','Dhaka','https://objectstorage.ap-dcc-gazipur-1.oraclecloud15.com/n/axvjbnqprylg/b/V2Ministry/o/office-ntp-dghs/2024/12/f692606f06fc40958086f6076d25c287.pdf#page=55','2026-12-08','published')
ON CONFLICT(id) DO NOTHING;


-- Separate Sonargaon Road location of Padma General Hospital; kept distinct from its CR Datta Road location.
INSERT INTO hospitals (id,name_bn,name_en,address_en,area_bn,area_en,phone,email,facility_type,division_en,district_en,source_url,source_checked_at,status)
VALUES ('batch1-padma-general-kathalbagan','পদ্মা জেনারেল হাসপাতাল লিঃ','Padma General Hospital Ltd.','290, Sonargaon Road, Kathalbagan Dhal, Banglamotor, Dhaka-1205','কাঁঠালবাগান','Kathalbagan','01837-930332; 01771-314319',NULL,'Private Hospital / Clinic','Dhaka','Dhaka','https://www.drasmaaurora.com/chamber','2026-12-08','published')
ON CONFLICT(id) DO NOTHING;
