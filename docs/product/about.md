# About KhedutSahay

KhedutSahay is a mobile-first companion to the Government of Gujarat’s i‑Khedut platform. It brings schemes, subsidies, crop advisories, real-time market prices, hyperlocal weather updates, and a communication channel with government officials and market analysts directly to farmers’ smartphones—anytime, anywhere—eliminating dependence on cyber cafés and paper-based processes. Backed by Firebase for authentication, data storage, real-time updates, notifications, and analytics, the app is designed for scalability and reliability.

## Problem Background
- A large share of India’s population depends on agriculture, yet access to government schemes and accurate information remains difficult.
- Traditional, paper-based workflows require farmers to visit government offices, causing delays, lack of transparency, and extra costs.
- The i‑Khedut portal made digital access possible, but many rural users still face friction due to limited access to computers and the need for in-person assistance.

## Our Solution
KhedutSahay transforms the i‑Khedut experience into a modern, easy-to-use mobile app. Farmers can discover eligible schemes, apply with guided forms, upload documents, and track application status in real time from their phones. In addition, farmers can consult live market rates (Mandi prices), check weather forecasts, and engage through an integrated communication channel for queries and updates. The app leverages Firebase (Auth, Firestore, Storage, Cloud Messaging, Analytics/Crashlytics) to deliver secure, real-time data with a clean and accessible Flutter UI.

## What You Can Do with KhedutSahay
- Discover government schemes with search and filters (department, category, year, location)
- See detailed eligibility, benefits, required documents, and deadlines
- Apply to schemes with step-by-step forms and document uploads
- Track application status and history (submitted, in-review, need info, approved, rejected)
- Get in-app notifications and optional push alerts for status changes and reminders
- Manage your profile, language preference, and contact details

## Key Features
- Modern dashboard with personalized insights and recommended schemes
- Real-time data: schemes, applications, and notifications backed by Firestore
- Multi-auth: Email/Password, Google Sign-In, and Phone/OTP
- Year-wise application listing with department filters
- Document management with secure uploads to cloud storage
- Accessibility: high contrast, large tap targets, and localization support
- Live market prices: up-to-date mandi rates to support better price decisions
- Weather center: hyperlocal forecasts and advisories for planning
- Communication channel: in-app messaging/queries with officials and market analysts (phase-wise rollout)

## Screens Overview
- Dashboard: personalized greeting, quick stats, recommended schemes, recent notifications
- Schemes List: filters (department, category, year, location), search, open/closed status
- Scheme Detail: eligibility, benefits, required documents, deadlines, FAQs, Apply action
- Apply Flow: stepper forms, validation, document uploads, submission confirmation
- Applications: year-wise and department filters, statuses, detail view with timeline/history
- Market Prices: real-time mandi rates with commodity and location filters
- Weather: current conditions and forecast with agricultural advisories
- Notifications: in-app notification center with read/unread and deep links
- Profile: personal and farm details, KYC/ID, language preference, verification
- Communications: secure channel to raise queries and receive updates (phased)

## How It Works
- Authentication via Firebase ensures secure login and persistent sessions.
- Data is stored in Firestore with real-time listeners for instant updates.
- Firestore Security Rules restrict access so each user can read/write only their own data.
- Optional FCM push notifications keep users informed about status changes.

## Benefits and Impact
- Saves time and costs by reducing travel and middlemen dependency
- Improves transparency of application progress and decisions
- Increases adoption of schemes by simplifying discovery and eligibility understanding
- Encourages data-driven advisories and targeted scheme recommendations

## Privacy and Security
- Only your data, in your control: users can access and update their own profile and applications
- Structured access with role-based security rules for public vs. private data
- Sensitive information is masked in UI and handled with care

## Roadmap (Highlights)
- Offline-friendly listing views using local caching and retries
- Save-as-draft for applications
- Rich analytics and insights for better recommendations
- Expanded language support and accessibility improvements

## Technology Overview
- Flutter (Dart) app with a modern, responsive UI
- Firebase backend: Authentication (Email/Google/Phone), Firestore, Cloud Storage, Cloud Messaging (FCM), Analytics, and Crashlytics
- Repository pattern for data access and clean separation of concerns

## Project References
- Authentication service: `lib/services/auth_service.dart`
- Auth routing wrapper: `lib/auth_wrapper.dart`
- Entry and auth screens: `lib/main.dart`, `lib/login_page.dart`, `lib/register_page.dart`, `lib/phone_auth_screen.dart`
- New UI modules (to be extended): dashboard, schemes, scheme detail, apply flow, applications, notifications, profile

---

## Localized Summaries

### Hindi (हिन्दी)
कृषि भारत की अर्थव्यवस्था की रीढ़ है, लेकिन कई किसानों को सरकारी योजनाओं की सही जानकारी, आवेदन प्रक्रिया और आवेदन की स्थिति ट्रैक करने में कठिनाई होती है। i‑Khedut पोर्टल ने डिजिटल पहुंच आसान बनाई, पर कंप्यूटर/साइबर कैफ़े पर निर्भरता अभी भी एक बाधा है।

KhedutSahay मोबाइल ऐप इन सेवाओं को सीधे किसान के स्मार्टफ़ोन तक पहुँचाता है। किसान योजनाएँ खोज सकते हैं, पात्रता/लाभ देख सकते हैं, आवश्यक दस्तावेज़ अपलोड करके आवेदन कर सकते हैं, और अपनी आवेदन स्थिति रियल‑टाइम में ट्रैक कर सकते हैं—वहीँ से, जहाँ वे हैं।

मुख्य विशेषताएँ: रियल‑टाइम डेटा (Firestore), आसान आवेदन, नोटिफ़िकेशन/अलर्ट, प्रोफ़ाइल मैनेजमेंट, और बहुभाषी समर्थन।

### Gujarati (ગુજરાતી)
કૃષિ ભારતની અર્થવ્યવસ્થાનું હાડકું છે, છતાં ઘણા ખેડુતોને સરકારી યોજનાઓ વિશે સાચી માહિતી, અરજી પ્રક્રિયા અને સ્ટેટસ ટ્રેકિંગમાં મુશ્કેલી પડે છે. i‑Khedut પોર્ટલે ડિજિટલ એક્સેસ સરળ બનાવી, પરંતુ કમ્પ્યુટર/સાઇબર કેફે પર નિર્ભરતા હજી પડકાર છે.

KhedutSahay મોબાઇલ એપ સમગ્ર i‑Khedut અનુભવને તમારા સ્માર્ટફોનમાં લાવે છે. ખેડુતો યોજનાઓ શોધી શકે છે, પાત્રતા/લાભ જોઈ શકે છે, જરૂરી દસ્તાવેજો અપલોડ કરીને અરજી કરી શકે છે, અને એપ્લિકેશનનો સ્ટેટસ રિયલ‑ટાઈમમાં જોઈ શકે છે.

મુખ્ય સુવિધાઓ: રિયલ‑ટાઈમ ડેટા (Firestore), સરળ અરજી પ્રક્રિયા, નોટિફિકેશન્સ/અલર્ટ, પ્રોફાઇલ મેનેજમેન્ટ અને બહુભાષી સપોર્ટ.

---

## One‑Line Pitch
KhedutSahay puts Gujarat’s i‑Khedut ecosystem in every farmer’s pocket—discover schemes, apply in minutes, and track progress in real time.
