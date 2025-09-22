# KhedutSahay Data Dictionary

This document defines Firestore collections and fields in a tabular format. See `docs/diagrams/data_dictionary_salt.puml` to export PNG/JPG via PlantUML.

## Conventions
- All timestamps are UTC (`serverTimestamp()` where applicable)
- Field names: lowerCamelCase
- Enums use lowercase string values

---

## Collection: `users`

| Field | Type | Required | Constraints / Enum | Example |
|---|---|---|---|---|
| userId | string | yes | equals FirebaseAuth uid | `uid_abc` |
| firstName | string | yes |  | `Ramesh` |
| lastName | string | no |  | `Patel` |
| mobile | string | yes | E.164 format | `+9198XXXXXXXX` |
| aadhaar | string | no | masked in UI; avoid logging | `XXXX-XXXX-1234` |
| address | string | no |  | `Vijapur, Mehsana` |
| language | string | yes | enum: `en`,`hi`,`gu` | `gu` |
| location.district | string | no |  | `Mehsana` |
| location.state | string | no |  | `Gujarat` |
| location.latitude | number | no |  | 23.588 |
| location.longitude | number | no |  | 72.369 |
| farmerProfile.landSize | number | no | unit: acres (or hectares) | 3.5 |
| farmerProfile.crops | string[] | no |  | `["cotton","wheat"]` |
| providerIds | string[] | no |  | `["password","google","phone"]` |
| createdAt | timestamp | yes | server set | `2025-09-18T...` |
| updatedAt | timestamp | yes | server set | `2025-09-18T...` |

---

## Collection: `departments`

| Field | Type | Required | Constraints / Enum | Example |
|---|---|---|---|---|
| name | string | yes |  | `Agriculture Dept` |
| code | string | yes | unique | `DOA` |
| contact | string | no |  | `+91-79-xxxxxxx` |
| active | boolean | yes |  | `true` |

---

## Collection: `schemes`

| Field | Type | Required | Constraints / Enum | Example |
|---|---|---|---|---|
| title | string | yes |  | `Drip Irrigation Subsidy` |
| dept | string | yes | ref `departments.code` | `DOA` |
| eligibility | string | yes |  | `Small/Marginal farmers…` |
| benefits | string | yes |  | `Up to 50% subsidy` |
| requiredDocuments | string[] | yes |  | `["Aadhaar","Bank Passbook"]` |
| status | string | yes | enum: `active`,`inactive`,`archived` | `active` |
| year | number | yes | e.g., 2025 | 2025 |
| startDate | timestamp | no |  |  |
| endDate | timestamp | no |  |  |
| createdAt | timestamp | yes | server set |  |
| updatedAt | timestamp | yes | server set |  |

---

## Collection: `applications`

| Field | Type | Required | Constraints / Enum | Example |
|---|---|---|---|---|
| userId | string | yes | ref `users/{uid}` | `uid_abc` |
| schemeId | string | yes | ref `schemes/{schemeId}` | `scheme123` |
| dept | string | yes | denorm from scheme | `DOA` |
| year | number | yes | denorm from scheme | 2025 |
| status | string | yes | enum: `draft`,`submitted`,`under_review`,`verified`,`rejected`,`approved`,`disbursed` | `submitted` |
| formData | map | yes | dynamic, validated by UI | `{ irrigatedArea: 2 }` |
| documents | map[] | no | `{name,url,type,size}` | see below |
| history | map[] | no | `{status,note,changedAt,changedBy}` | see below |
| createdAt | timestamp | yes | server set |  |
| updatedAt | timestamp | yes | server set |  |

Documents item example:
- `{ name: "aadhaar.pdf", url: "gs://bucket/uploads/applications/app_001/aadhaar.pdf", type: "application/pdf", size: 240000 }`

History item example:
- `{ status: "submitted", note: "User submitted", changedAt: <ts>, changedBy: "uid_abc" }`

---

## Collection: `notifications`

| Field | Type | Required | Constraints / Enum | Example |
|---|---|---|---|---|
| userId | string | yes | ref `users/{uid}` | `uid_abc` |
| type | string | yes | enum: `system`,`application`,`advisory`,`alert` | `application` |
| title | string | yes |  | `Application Submitted` |
| body | string | yes |  | `Your application was submitted successfully.` |
| target | map | no | e.g., `{applicationId, schemeId}` | `{ applicationId: "app_001" }` |
| read | boolean | yes | default false | `false` |
| createdAt | timestamp | yes | server set |  |

---

## Collection: `marketInfo`

| Field | Type | Required | Constraints / Enum | Example |
|---|---|---|---|---|
| cropName | string | yes |  | `cotton` |
| locationId | string | no | or use fields for district/state |  |
| date | timestamp | yes | date granularity | `2025-09-18` |
| price | number | yes | unit: per quintal/kg | 7250 |

---

## Collection: `weatherInfo`

| Field | Type | Required | Constraints / Enum | Example |
|---|---|---|---|---|
| locationId | string | no | or use fields for district/state |  |
| date | timestamp | yes | date granularity | `2025-09-18` |
| forecast | string | yes |  | `Light rain` |
| temperature | number | no | Celsius | 31.5 |
| humidity | number | no | percent | 62 |

---

## Recommended Indexes

- `schemes`: (dept, year), (year, status), status
- `applications`: (userId, year), (userId, dept), (userId, status), (schemeId, status)
- `notifications`: (userId, read), (userId, createdAt desc)
- `marketInfo`: (cropName, date), (district/state, date) if denormalized
- `weatherInfo`: (locationId, date)

## Status Transitions (applications.status)
- `draft -> submitted`
- `submitted -> under_review`
- `under_review -> verified | rejected`
- `verified -> approved`
- `approved -> disbursed`

## Storage
- `uploads/applications/{applicationId}/{filename}`
- metadata: `contentType`, `uid`, `schemeId`
- validate size and mime types client-side and in rules
