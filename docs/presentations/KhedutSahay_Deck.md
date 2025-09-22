---
marp: true
paginate: true
theme: default
class: lead
backgroundColor: #ffffff
---

# KhedutSahay
### Mobile Companion to Gujarat’s i‑Khedut Platform

- Flutter + Firebase
- Real-time schemes, applications, market prices, weather, communications


---

## Agenda
- Problem & Context
- Solution Overview
- Key Features & Screens
- Architecture (Flutter + Firebase)
- Data Model & Security
- Notifications & Analytics
- Impact & Roadmap
- Demo Flow


---

## Problem Background
- Agriculture is India’s backbone; farmers face friction accessing schemes and accurate info
- Paper-based processes cause delays, low transparency, extra expenses
- i‑Khedut portal digitized access, but computers/cyber cafés remain a barrier in rural areas


---

## Solution: KhedutSahay
- Mobile-first app bringing the whole i‑Khedut ecosystem to smartphones
- Discover schemes, apply with guided forms and uploads
- Track applications year-wise with department filters
- Real-time mandi prices and hyperlocal weather updates
- In-app communication with officials/analysts (phased rollout)


---

## Value Proposition
- Faster, transparent, and accessible scheme access
- Data-driven decisions via prices and weather
- Reduced dependency on middlemen and travel
- Localized, accessible UI for rural contexts


---

## Key Features
- Modern dashboard with personalized insights
- Schemes list, filters, and detailed eligibility/benefits
- Guided apply flow with validation and document uploads
- Applications tracking: status, timeline, history
- Market prices (mandi rates) by commodity/location
- Weather center: forecast + advisories
- Notifications center (in-app + optional push)
- Profile management, KYC/ID, language preference
- Communication channel (queries/updates) [phased]


---

## Screens Overview
- Dashboard
- Schemes List & Scheme Detail
- Apply Flow (Stepper)
- Applications (Year/Department Filters)
- Market Prices
- Weather
- Notifications
- Profile
- Communications


---

## Architecture (Flutter + Firebase)
- Flutter (Dart) app with responsive, accessible UI
- Firebase services:
  - Authentication (Email/Google/Phone OTP)
  - Firestore (real-time DB)
  - Cloud Storage (documents/photos)
  - Cloud Messaging (FCM notifications)
  - Analytics & Crashlytics
- Repository pattern for clean data access


---

## Data Model (Firestore)
- users/{userId}
  - profile, address, farmerProfile, language, providerIds
- schemes/{schemeId}
  - title, dept, eligibility, benefits, requiredDocuments, status, year
- applications/{applicationId}
  - userId, schemeId, status, formData, documents[], history[], timestamps
- notifications/{notificationId}
  - userId, type, title, body, target, read, createdAt
- departments/{departmentId}
  - name, code, contact, active


---

## Security & Privacy
- Firestore Rules:
  - Users can read/write only their own profile
  - Users can read/write only their own applications
  - Schemes read public; writes restricted (admin/department roles)
  - Notifications scoped to user
- Validate file types/size for uploads; mask sensitive fields in UI


---

## Notifications & Analytics
- In-app notifications + optional FCM push
- Key events:
  - scheme_view, scheme_apply_click
  - application_submitted, application_status_changed
  - notification_open, profile_updated
- Crash reporting and performance monitoring


---

## Impact
- Save time and costs; reduce travel and cyber café dependency
- Improve transparency and trust
- Increase adoption of beneficial schemes
- Enable data-driven planning with weather and market insights


---

## Roadmap
- Save-as-draft for applications
- Offline-friendly caching & retries
- Rich analytics for recommendations
- Expanded language & accessibility support
- Communications channel rollout and moderation tools


---

## Demo Flow
1) Login/Registration (Email/Google/Phone)
2) Dashboard with personalized recommendations
3) Browse Schemes -> Filters -> Scheme Detail
4) Apply -> Stepper form -> Upload documents -> Submit
5) View Applications -> Year/Department -> Detail & Timeline
6) Market Prices & Weather overview
7) Notifications center


---

## Localization Slides
**Hindi (हिन्दी):**
कृषि भारत की रीढ़ है, पर सही योजना जानकारी और आवेदन प्रक्रिया कठिन है। KhedutSahay मोबाइल ऐप i‑Khedut को आपके स्मार्टफ़ोन पर लाता है—योजनाएँ खोजें, आवेदन करें, स्थिति ट्रैक करें, मंडी भाव और मौसम देखें, और अधिकारियों से जुड़ें।

**Gujarati (ગુજરાતી):**
કૃષિ ભારતની અર્થવ્યવસ્થાનું હાડકું છે. KhedutSahay એપ i‑Khedutને તમારા સ્માર્ટફોનમાં લાવે છે—યોજનાઓ શોધો, અરજી કરો, સ્ટેટસ ટ્રેક કરો, બજાર ભાવ અને હવામાન જુઓ, અને અધિકારીઓ સાથે જોડાઓ.


---

## One‑Line Pitch
KhedutSahay puts Gujarat’s i‑Khedut ecosystem in every farmer’s pocket—discover schemes, apply in minutes, track progress, check market rates and weather, and connect with officials.


---

## Contact
- Project: KhedutSahay
- Stack: Flutter + Firebase
- Docs: `docs/product/about.md`
