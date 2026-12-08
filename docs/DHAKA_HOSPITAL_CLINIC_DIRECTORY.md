# Dhaka City Hospital and Clinic Directory

**Snapshot checked:** 2026-12-08  
**Official source:** [DGHS Facility Registry — Ministry of Health and Family Welfare](https://hrm.dghs.gov.bd/public/facility-registry/)

## Scope

This export contains the 940 currently published entries returned by DocRating's Dhaka City area filter. It is a city-area scope, not the whole Dhaka District: Dhamrai, Dohar, Keraniganj, Nawabganj, and Savar are not included in this city export.

## Verified counts

- 940 published facility records.
- 939 distinct English names.
- One repeated English name: Royal Multispeciality Hospital. Both entries are retained because the registry lists two different Mohammadpur addresses; they represent separate branches.
- All 940 records have an official DGHS Facility Registry profile URL.
- 61 records have no address in the source dataset; these remain blank.
- 211 records have no phone number in the source dataset; these remain blank.

## Facility types

The list is not 940 general hospitals. It includes the DGHS facility categories currently returned by the Dhaka City filter, including private hospital/clinic, NGO hospital/clinic, postgraduate and specialized hospitals, medical college hospitals, special-purpose hospitals, and other listed health facilities. The facility type is included per row in the CSV so visitors can distinguish them.

## Public access

- Website directory: https://docrating.skytechltd005.workers.dev/hospitals
- CSV export: https://docrating.skytechltd005.workers.dev/dhaka-hospital-clinic-directory.csv
- API source used by the website: https://medical-review-api.skytechltd005.workers.dev/api/hospitals?district=Dhaka

## Data handling

- Names, Bangla names, areas, facility types, addresses, phones, and source URLs are copied from the existing published DGHS-derived DocRating facility records.
- No missing address or phone number has been invented.
- Same-name facilities are not merged when their addresses differ.
- This is a directory snapshot, not a guarantee that every facility is currently operating or accepting patients. Visitors should confirm details with the facility.
