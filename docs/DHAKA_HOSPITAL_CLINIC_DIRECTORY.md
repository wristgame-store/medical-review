# Dhaka City Hospital and Clinic Directory

**Snapshot checked:** 2026-12-08  
**Official source:** [DGHS Facility Registry — Ministry of Health and Family Welfare](https://hrm.dghs.gov.bd/public/facility-registry/)

## Scope

This export contains the 1,041 records returned by DocRating's Dhaka City area filter. It is a city-area scope, not the whole Dhaka District: Dhamrai, Dohar, Keraniganj, Nawabganj, and Savar are not included in this city export.

## Verified counts

- 1,041 facility records in the published CSV snapshot.
- 1,041 rows across 119 distinct area labels.
- Duplicate names are retained when source records represent separate branches or registry entries; records are not merged solely by name.
- 1,038 records have a source URL; three records have no source URL in the source dataset.
- 60 records have no address in the source dataset; these remain blank.
- 219 records have no phone number in the source dataset; these remain blank.

## Facility types

The list is not a count of general hospitals. It includes the DGHS facility categories currently returned by the Dhaka City filter, including private hospital/clinic, NGO hospital/clinic, postgraduate and specialized hospitals, medical college hospitals, special-purpose hospitals, and other listed health facilities. The facility type is included per row in the CSV so visitors can distinguish them.

## Public access

- Website directory: https://docrating.skytechltd005.workers.dev/hospitals
- CSV export: https://docrating.skytechltd005.workers.dev/dhaka-hospital-clinic-directory.csv
- API source used by the website: https://medical-review-api.skytechltd005.workers.dev/api/hospitals

## Data handling

- Names, Bangla names, areas, facility types, addresses, phones, and source URLs are copied from the existing published DGHS-derived DocRating facility records.
- No missing address or phone number has been invented.
- Same-name facilities are not merged when their addresses differ.
- This is a directory snapshot, not a guarantee that every facility is currently operating or accepting patients. Visitors should confirm details with the facility.
