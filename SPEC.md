# Swasthio — Decentralized Patient Ecosystem
## Complete Product Design Specification + Flutter Engineering Blueprint

---

## 1. PRODUCT EXPERIENCE CONCEPT

### Concept Narrative

Swasthio is built on a single radical premise: **you are the center of your own health universe.**
In fragmented healthcare systems, data lives in silos — scattered across hospital portals, lab apps, insurer dashboards, and paper files. The patient is treated as a passive recipient, not an orchestrator. Swasthio inverts this.

The app's core metaphor is the **living node** — a network visualization where the patient occupies the center, and every actor in their care ecosystem (doctors, labs, pharmacies, caregivers, insurers, emergency contacts, wellness experts) orbits them as a constellation of relationships. These are not static icons — they breathe, pulse, and respond. Connection strength, consent status, and data flow are all visually encoded. The patient controls who has access to what, in real time.

Visually, Swasthio speaks the language of late-night trust: deep surfaces, calibrated glow, unhurried motion. Nothing is loud. Everything is intentional. The design assumes the user may be stressed, fatigued, or managing serious health events — and responds with calm authority rather than soft cheerfulness.

The interaction philosophy is **Orbital Control**: the patient's data orbits them; they pull it close or push it away. Consent is physical. Sharing feels like a deliberate gesture, not a checkbox.

### Design Language Name
**"Orbital Dark"** — deep-space surfaces, node-based composition, bioluminescent accent system, motion that follows gravitational metaphors.

### Emotional Goals
| Goal | Expression |
|------|-----------|
| **Trust** | Consistent hierarchy, medical precision, clear data provenance |
| **Control** | Consent gestures, granular permissions, revocation always visible |
| **Continuity** | Unified timeline spanning all care actors, persistent health context |
| **Calm Urgency** | Alert escalation system that communicates severity without panic |
| **Agency** | Patient initiates all key flows; system serves, never demands |

---

## 2. INFORMATION ARCHITECTURE

### Primary User Roles

| Role | App Entry | Core Need |
|------|-----------|-----------|
| **Patient** | Full ecosystem hub | Own their data, orchestrate care |
| **Family/Caregiver** | Delegated view with permissions | Monitor, coordinate, act on behalf |
| **Doctor/Provider** | Provider portal (linked app) | Shared notes, records, messaging |
| **Lab/Diagnostics** | Lab portal | Order intake, result push |
| **Pharmacy** | Pharmacy portal | Prescription intake, refill signals |
| **Insurance/Claims** | Claims portal | Eligibility, authorization, remittance |
| **Wellness Specialist** | Specialist portal | Wellness plans, progress, goals |
| **Emergency Responder** | Emergency card (no login) | Critical history, contacts, meds, allergies |

### Top-Level Navigation Model

**Pattern: Radial Command Hub + Contextual Drawer**

Rationale over standard bottom tabs:
- Bottom tabs fragment ecosystem into silos — reinforcing the problem we're solving
- The ecosystem graph IS the home — navigation should emerge from it
- A persistent floating command ring (3 primary actions) + gesture-to-expand drawer prevents cognitive overload while keeping depth accessible
- Context changes (timeline view vs. network view) happen within the hub, not between tabs

**Navigation Structure:**
```
[Root]
├── Hub (Ecosystem Graph — always home)
│   ├── Timeline overlay (swipe up from Hub)
│   ├── Quick Actions ring (tap center node)
│   └── Actor deep-dives (tap orbit nodes)
├── Vault (Records + Consent)
├── Care (Appointments + Teleconsult + Team)
├── Health (Labs + Meds + Vitals)
└── Profile (Settings + Privacy + Emergency Card)
```

---

## 3. COMPLETE SCREEN INVENTORY

### A. Onboarding & Identity (8 screens)

#### A1. Welcome Splash
- **Purpose:** First impression, brand anchoring
- **Primary Actions:** "Begin your health orbit" CTA
- **Key Components:** Animated ecosystem graph teaser (nodes assembling), wordmark, tagline "You. At the center."
- **Interaction States:** Auto-advances (3.5s) or tap-to-skip
- **Accessibility:** Reduced motion respects system setting; skip always visible
- **Visual:** Dark void background, nodes coalescing from scatter to orbit formation

#### A2. Intent Selection
- **Purpose:** Role identification (Patient vs. Caregiver vs. Provider)
- **Primary Actions:** Role selection (large tap targets)
- **Key Components:** Role cards with orbital icon, role description, "I'm managing care for someone else" sub-option
- **States:** Selected state shows gentle glow pulse; unselected dims
- **Accessibility:** Each card aria-labelled with full role description

#### A3. Phone Verification
- **Purpose:** Identity anchor (phone as primary identifier)
- **Key Components:** Country code selector, phone input, OTP 6-digit field, resend timer
- **States:** Loading (spinner in send button), error (inline message, not modal), success (node pulse animation then advance)
- **Accessibility:** OTP auto-fill from SMS; numeric keyboard forced

#### A4. Biometric & Security Setup
- **Purpose:** Establish security posture
- **Key Components:** Face ID / Fingerprint enrollment prompt, PIN fallback, security level explanation (why biometric preferred)
- **States:** Enrollment success triggers a "lock closed" micro-animation

#### A5. Consent Framework
- **Purpose:** Granular consent before data touches the system
- **Key Components:** Consent items as toggleable modules (not walls of text), expandable detail for each, "Minimum required" vs. "Recommended" grouping
- **States:** Each item confirmed → locks with checkmark animation
- **Accessibility:** Each consent item must be independently reachable and toggleable

#### A6. Health Profile Creation
- **Purpose:** Build the base health node
- **Key Components:** Name/DOB/sex, blood type, chronic conditions (chip selector), known allergies, emergency contact
- **States:** Progressive disclosure — each section expands after prior completes
- **Visual:** As fields fill, the central node on background fills with data (visual metaphor)

#### A7. Care Network Invitation
- **Purpose:** Immediately populate the ecosystem
- **Key Components:** "Invite your doctor" (QR or link), "Connect your pharmacy", phone book scan (with permission), skip option
- **States:** Each invite sent → node appears in orbit animation

#### A8. Onboarding Complete
- **Purpose:** Emotional handoff — "your orbit is live"
- **Key Components:** Completed ecosystem graph (even if minimal), personalized greeting, "Enter my ecosystem" CTA
- **Visual:** Nodes orbit majestically around patient node; subtle particle field

---

### B. Patient Hub & Ecosystem Graph (4 screens)

#### B1. Dynamic Patient Hub
- **Purpose:** Living home screen — status + ecosystem at a glance
- **Primary Actions:** Open timeline, initiate SOS, add actor, open vault
- **Key Components:**
  - Central patient node (avatar + status ring — color-coded health status)
  - Orbital actor nodes (each category: provider, lab, pharmacy, caregiver, insurer)
  - Relationship edges (animated lines — thickness = data flow frequency)
  - Notification badges on individual nodes
  - Floating command ring (3 primary actions)
  - Quick health summary strip (last vitals, next appointment, active meds count)
- **Interaction States:** Tap node → node expands in-place with quick actions; long-press → context menu; drag to rearrange orbit order
- **Accessibility:** All nodes keyboard-navigable; screen reader announces each node's role and connection status

#### B2. Node Detail Expansion
- **Purpose:** Deep-dive into any ecosystem actor from hub
- **Key Components:** Actor header (avatar, role, institution), connection status, data shared with actor, last interaction timestamp, message shortcut, consent management
- **Visual:** Node expands as a bottom sheet that blurs the graph behind it

#### B3. Network Health View
- **Purpose:** Aggregate ecosystem health status — are all connections current?
- **Key Components:** Connection staleness indicators, last-synced timestamps, pending consent requests, suggested new connections
- **States:** "Strong ecosystem" vs. "Attention needed" banner

#### B4. Ecosystem Onboarding Nudge
- **Purpose:** Guide patient to add more actors when ecosystem is sparse
- **Key Components:** Empty orbit slots with gentle pulse, "Add a [role]" suggestions, benefits of connecting each type

---

### C. Care Journey Timeline (3 screens)

#### C1. Unified Timeline (root)
- **Purpose:** Single chronological view across all care events
- **Key Components:** 
  - Vertical timeline with category-color coding (appointments = azure, labs = amber, meds = teal, alerts = crimson)
  - Filterable by category, actor, date range
  - Future events (upcoming) vs. past events with distinct visual treatment
  - "Today" anchor with current time indicator
  - Pinned critical events
- **States:** Loading skeleton (timeline bone animation), empty (invite to log first event), offline (stale-data banner)

#### C2. Timeline Event Detail
- **Purpose:** Full context on a single care event
- **Key Components:** Event header (type, date, actor), event data (documents, results, notes), related events linked below, share/export control
- **States:** Image/PDF preview inline; loading per attachment

#### C3. Add Timeline Event (Manual)
- **Purpose:** Patient-initiated logging
- **Key Components:** Event type selector, date/time picker, actor association, notes, attachment upload
- **Accessibility:** Voice-to-text for notes field

---

### D. Care Team Collaboration (5 screens)

#### D1. Provider Directory
- **Purpose:** Browse and add healthcare providers
- **Key Components:** Search by name/specialty/location, filter chips, provider cards (name, specialty, institution, connected status), verified badge
- **States:** Loading, empty search, no results

#### D2. Provider Profile
- **Purpose:** Detailed view of a provider
- **Key Components:** Provider header, specialties, affiliated institution, shared records list, message history preview, consent summary, "Add to my care team" CTA
- **Visual:** Provider node shown in orbit metaphor context

#### D3. Care Team Formation
- **Purpose:** Manage the active care team
- **Key Components:** Team member list with roles, permission levels per member, active since date, remove/edit controls, team health score
- **States:** Pending invitation (dashed node), active (solid node), inactive (dimmed)

#### D4. Secure Messaging
- **Purpose:** Encrypted provider-patient communication
- **Key Components:** Thread list, message bubbles (patient right, provider left), attachment support, read receipts, encryption status indicator
- **States:** Unread badge, typing indicator, message delivery states
- **Accessibility:** Messages announced in order; attachments described

#### D5. Shared Notes
- **Purpose:** Collaborative care notes (provider + patient annotations)
- **Key Components:** Note list sorted by date, author badge, patient-added annotations in distinct color, filter by author/date

---

### E. Records & Consent Vault (5 screens)

#### E1. Records Repository (root)
- **Purpose:** Master list of all health documents
- **Key Components:** Category tabs (imaging, labs, prescriptions, reports, insurance), search, sort (date/type/source), upload button, folder structure
- **States:** Loading, empty per-category CTA, syncing indicator

#### E2. Record Detail / Viewer
- **Purpose:** View a single record
- **Key Components:** PDF/image viewer, metadata (source, date, actor), sharing controls, annotation tool, download
- **Accessibility:** PDF text extraction for screen reader; ARIA labels on all controls

#### E3. Consent Management
- **Purpose:** Control who-sees-what, always
- **Key Components:** 
  - Active consent grants (actor → data type → expiry)
  - Consent toggle with animated lock icon
  - Revocation with impact preview ("This will remove access to 3 records from Dr. Kumar")
  - Pending consent requests
- **Visual:** Data-flow pathways animate off when consent revoked — same pathway animation as ecosystem graph

#### E4. Consent Audit Trail
- **Purpose:** Immutable log of all consent events
- **Key Components:** Chronological event log (granted, viewed, revoked, requested), actor name, timestamp, data scope
- **States:** Exportable to PDF

#### E5. Record Sharing
- **Purpose:** Share specific records with external parties
- **Key Components:** Record selector, recipient (from care team or external email/link), expiry setting, watermark option, share link generation
- **States:** Generating link (progress animation), copied confirmation

---

### F. Appointments & Teleconsult (5 screens)

#### F1. Appointment Booking
- **Purpose:** Schedule with any provider in ecosystem
- **Key Components:** Provider selector, calendar view (available slots highlighted), appointment type (in-person/teleconsult), reason for visit, insurance pre-auth note
- **States:** Slot unavailable (greyed), loading availability

#### F2. Appointment Detail / Prep
- **Purpose:** Pre-visit preparation checklist
- **Key Components:** Appointment header (doctor, time, location/link), prep checklist (bring records, fast if required, etc.), document attachment, add to calendar, directions/link
- **States:** Items checked off trigger subtle completions; all done → "You're ready" state

#### F3. Teleconsult Session Room
- **Purpose:** In-app video consultation
- **Key Components:** Video tiles (provider large, patient PiP), audio/video controls, chat panel, record sharing button (send record to provider during call), end + follow-up CTA
- **States:** Connecting, connected, poor network warning (gentle banner), ended
- **Accessibility:** Captions support; high-contrast mode for video controls

#### F4. Follow-Up Plan
- **Purpose:** Structured post-appointment action items
- **Key Components:** Provider-authored actions (medications, tests ordered, follow-up date), patient notes, tasks list (completable), link to any new records added by provider
- **States:** Tasks completed → timeline event auto-created

#### F5. Appointment History
- **Purpose:** Past appointments with outcomes
- **Key Components:** Chronological list, status badges (completed, cancelled, no-show), summary of follow-up items, re-book CTA

---

### G. Labs & Diagnostics (5 screens)

#### G1. Test Ordering
- **Purpose:** Order diagnostic tests from connected labs
- **Key Components:** Lab selector, test catalog (search/filter by category), doctor-ordered vs. self-ordered toggle, insurance coverage indicator, collection method (home visit / walk-in)
- **States:** Loading catalog, OOS tests dimmed

#### G2. Sample Tracking
- **Purpose:** Real-time status of submitted samples
- **Key Components:** Order timeline (ordered → collected → processing → resulted), ETA, lab technician contact, cancel option (pre-collection only)
- **Visual:** Progress animation along a linear track; node pulses at each stage

#### G3. Result Dashboard
- **Purpose:** View and interpret lab results
- **Key Components:** 
  - Result summary card (normal/abnormal/critical flags)
  - Individual parameter list with reference range bars
  - Trend sparklines (this result vs. historical)
  - "What does this mean?" interpretation hint (non-diagnostic)
  - Share with doctor CTA
- **Visual:** Reference range bars in dark mode — green zone, amber caution, red critical
- **States:** Pending (animated waiting state), partial (some results in), complete

#### G4. Diagnostic Trends
- **Purpose:** Historical visualization of key lab metrics
- **Key Components:** Metric selector, line chart with historical data, target range band, annotation points (events that may have influenced), export
- **Visual:** Dark-mode chart with glowing line, subtle area fill

#### G5. Interpretation & Education
- **Purpose:** Contextual health literacy without replacing diagnosis
- **Key Components:** Parameter explanation, what affects this value, questions to ask your doctor, related conditions (informational only, not diagnostic)
- **Accessibility:** Reading level targeting 8th grade; expandable for detail

---

### H. Medications & Adherence (5 screens)

#### H1. Medication Schedule
- **Purpose:** Master view of all active medications
- **Key Components:** 
  - Medication list (name, dose, frequency, prescriber, refill status)
  - Daily schedule grid (AM/PM/PRN slots)
  - Today's adherence ring (% doses taken)
  - Missed dose handling CTA
- **States:** Upcoming (grey), due (amber pulse), taken (green check), missed (red flag)

#### H2. Medication Detail
- **Purpose:** Full profile of a single medication
- **Key Components:** Drug name + generic, dosage instructions, prescriber, fillable at (linked pharmacy), interaction check, side effect list, refill timeline
- **States:** Low-refill warning (< 7 days) shows prominent banner

#### H3. Drug Interaction Checker
- **Purpose:** Surface known interactions between active meds
- **Key Components:** Interaction matrix (severity-coded), explanation per interaction, recommend review CTA (opens message to prescriber)
- **Visual:** Interaction severity uses same semantic color system (info/warning/critical)

#### H4. Refill Flow
- **Purpose:** Request refill from connected pharmacy
- **Key Components:** Medication selector, linked pharmacy with address, refill quantity, insurance coverage check, delivery vs. pickup, confirmation
- **States:** Pharmacy closed (show hours), no coverage (estimated cost shown)

#### H5. Adherence Analytics
- **Purpose:** Historical adherence patterns
- **Key Components:** Weekly/monthly adherence chart, streak indicators, missed-dose patterns (time of day, day of week), correlation hints (adherence vs. symptom reports)
- **Visual:** Heatmap-style calendar for adherence; dark mode with semantic fill colors

---

### I. Insurance & Payments (4 screens)

#### I1. Coverage & Eligibility
- **Purpose:** Current insurance status at a glance
- **Key Components:** Insurer name + plan, coverage type, deductible progress bar (met/remaining), co-pay schedule, network status of current providers
- **States:** Coverage expired (prominent warning), pending verification (animated)

#### I2. Claims Dashboard
- **Purpose:** Track all insurance claims
- **Key Components:** Claims list (date, provider, amount, status), claim status badges (submitted/under-review/approved/denied/paid), filter by status/date
- **States:** Denied claim shows appeal CTA

#### I3. Claim Detail
- **Purpose:** Full claim lifecycle view
- **Key Components:** Claim timeline, service description, billed vs. allowed vs. paid amounts, explanation of benefits, appeal option
- **Visual:** Amount breakdown as stacked horizontal bar

#### I4. Payments & Receipts
- **Purpose:** Out-of-pocket payment history
- **Key Components:** Transaction list, receipts downloadable as PDF, payment method management, upcoming bills

---

### J. Emergency Mode (3 screens)

#### J1. Emergency Trigger / SOS
- **Purpose:** Rapid emergency activation (accessible from lock screen widget intent)
- **Primary Actions:** Hold-to-confirm SOS (prevents accidental trigger), share location, call emergency contact, call 911
- **Key Components:** Full-screen red overlay (distinct from all other screens), hold button with circular progress countdown, cancel within 3 seconds
- **Interaction:** Haptic escalation during hold (increasing intensity), audio alert
- **Accessibility:** Large targets, no fine motor required

#### J2. Emergency Card (No-auth access)
- **Purpose:** Critical info accessible to first responders without biometric
- **Key Components:** Patient name, DOB, blood type, critical allergies, active medications, chronic conditions, emergency contacts, DNR if applicable
- **Design:** High-contrast mode only (white/red on black), no branding clutter
- **Security:** Read-only; medical ID only; no private records accessible

#### J3. Live Location Sharing
- **Purpose:** Share real-time location with emergency contacts during active SOS
- **Key Components:** Map showing patient location, contacts receiving location (with seen indicator), stop sharing CTA, status updates
- **States:** Location permission denied (manual address entry fallback)

---

### K. Community & Support (3 screens)

#### K1. Community Hub
- **Purpose:** Condition-specific peer support spaces
- **Key Components:** Joined groups list, discover new groups (condition filter), trending discussions, moderation status badge
- **States:** Empty (suggest joining first group)

#### K2. Group Space
- **Purpose:** Moderated community for a specific condition/topic
- **Key Components:** Discussion feed (posts, reactions, comments), pinned resources, expert AMAs, report function, member count
- **Accessibility:** All discussions keyboard-navigable; images described

#### K3. Peer Programs
- **Purpose:** Structured peer support matching
- **Key Components:** Program list (e.g., "Post-surgery recovery buddy"), enroll CTA, match status, messaging with matched peer (de-identified or opted-in real name)

---

### L. Settings & Privacy (4 screens)

#### L1. Settings Root
- **Purpose:** Master settings surface
- **Key Components:** Account, security, notifications, data & privacy, connected devices, appearance, help & support, sign out
- **Visual:** Grouped list with section headers; no icons for visual noise reduction

#### L2. Security Settings
- **Purpose:** Auth and security management
- **Key Components:** Biometric toggle, PIN change, active sessions list (device + last seen), revoke session per device, login activity log

#### L3. Data & Privacy
- **Purpose:** Full data control
- **Key Components:** Connected integrations, data export (FHIR-compliant JSON + PDF), account deletion with data wipe, anonymized analytics opt-out, third-party data sharing controls

#### L4. Appearance & Accessibility
- **Purpose:** Personalize within the design system
- **Key Components:** Theme intensity (Dark / Deep Dark / AMOLED), text scale override, motion reduction toggle, color contrast boost, haptic feedback toggle

---

## 4. VISUAL LANGUAGE SYSTEM

### Color System — Semantic Tokens

#### Surface Layers (Elevation Model)
```
surface-base:       #080A0F   — void; deepest background
surface-01:         #0D1017   — cards, sheets resting on base
surface-02:         #131820   — elevated cards, modals
surface-03:         #1A2130   — overlays, popovers
surface-highlight:  #1F2A3C   — hover/active states
surface-glass:      rgba(19,24,32,0.72) + backdrop-blur(20)
```

#### Text Hierarchy
```
text-primary:       #F0F4FF   — primary content (high contrast)
text-secondary:     #8A9AB5   — supporting text
text-tertiary:      #4A5568   — placeholder, disabled
text-inverse:       #080A0F   — text on light surfaces
text-accent:        #4FC3F7   — interactive text, links
```

#### Accent System — "Bioluminescent"
```
accent-primary:     #4FC3F7   — azure; primary interactive (trust, clarity)
accent-primary-dim: #1C4F6E   — pressed/subtle state
accent-glow:        rgba(79,195,247,0.15) — ambient glow for primary elements

accent-vital:       #00E5A0   — teal-green; health positive, vitals normal
accent-vital-dim:   #004D35

accent-amber:       #FFB547   — warm amber; caution, labs, pending
accent-amber-dim:   #5C3A00

accent-crimson:     #FF4D6A   — critical alerts, emergency, errors
accent-crimson-dim: #6B0020

accent-violet:      #A78BFA   — wellness, community, mental health
accent-violet-dim:  #3D2980
```

#### Semantic Feedback Colors
```
status-success:     #00E5A0
status-warning:     #FFB547
status-error:       #FF4D6A
status-info:        #4FC3F7
status-neutral:     #8A9AB5
```

#### Gradient Tokens
```
gradient-hub:       radial from #0D1A2E to #080A0F — ecosystem graph bg
gradient-card:      linear 135° from surface-01 to surface-02
gradient-glow-azure: radial rgba(79,195,247,0.08) — node hover bloom
gradient-emergency: linear 135° #3D0010 to #080A0F — emergency mode
```

---

### Typography System

**Primary Typeface:** `Inter` (variable font — weight 300–800)
**Display/Heading Typeface:** `Sora` (weight 400–700) — geometric, distinctive, medical-adjacent
**Monospace:** `JetBrains Mono` (for values, IDs, codes)

#### Type Scale
```
display-xl:   Sora 700, 40sp, -0.5 letter-spacing   — splash headlines
display-lg:   Sora 700, 32sp, -0.4                   — screen titles
display-md:   Sora 600, 26sp, -0.3                   — section headers
heading-lg:   Inter 600, 22sp, -0.2                  — card titles
heading-md:   Inter 600, 18sp, -0.1                  — list headers
heading-sm:   Inter 500, 15sp,  0                    — subsection labels
body-lg:      Inter 400, 16sp,  0.1                  — primary body
body-md:      Inter 400, 14sp,  0.1                  — secondary body
body-sm:      Inter 400, 12sp,  0.2                  — captions, metadata
label-lg:     Inter 500, 14sp,  0.4                  — buttons, tabs
label-sm:     Inter 500, 11sp,  0.6                  — badges, chips
mono-md:      JetBrains Mono 400, 14sp, 0            — numeric values, IDs
mono-sm:      JetBrains Mono 400, 12sp, 0            — small codes
```

---

### Spacing System
```
Base: 4dp grid
space-1:  4dp   — tight
space-2:  8dp   — small gap
space-3:  12dp
space-4:  16dp  — standard component padding
space-5:  20dp
space-6:  24dp  — section gap
space-8:  32dp  — major section spacing
space-10: 40dp
space-12: 48dp  — screen padding top/bottom
space-16: 64dp  — large layout gap
```

### Corner Radius System
```
radius-xs:   4dp   — chips, badges
radius-sm:   8dp   — small cards, buttons
radius-md:   12dp  — standard cards
radius-lg:   16dp  — sheets, modals
radius-xl:   24dp  — large cards, panels
radius-2xl:  32dp  — bottom sheets
radius-full: 9999dp — pills, avatars
```

### Elevation / Shadow / Glow System
```
shadow-sm:   0 2px 8px rgba(0,0,0,0.4)
shadow-md:   0 4px 16px rgba(0,0,0,0.5)
shadow-lg:   0 8px 32px rgba(0,0,0,0.6)
glow-accent: 0 0 16px rgba(79,195,247,0.25)
glow-vital:  0 0 16px rgba(0,229,160,0.2)
glow-alert:  0 0 20px rgba(255,77,106,0.3)
```

### Icon System
- **Style:** Custom outlined icons, 1.5dp stroke, 24dp base size, optically balanced
- **Package:** `lucide_flutter` (closest to target quality) + custom SVG set for medical-specific icons
- **Medical icons:** Custom: stethoscope, DNA helix, pill, ECG line, cell structure atoms
- **Interactive icons:** Filled variant on active state only

### Chart/Data Visualization Style (Dark Mode)
- **Line charts:** Single glowing neon line on deep background, no heavy grid lines (subtle 10% opacity grid)
- **Area charts:** Gradient fill from accent color to transparent, linear gradient downward
- **Bar charts:** Rounded top corners (radius-xs), semantic colors, subtle glow on selected bar
- **Reference ranges:** Semi-transparent band overlay (teal for normal range)
- **Sparklines:** 1dp line, no axes, inline with list items
- **Heatmap calendars:** Surface-01 base, accent-vital for high adherence, amber for partial, crimson for miss
- **Typography in charts:** mono-sm for axis values, label-sm for annotations

---

## 5. MOTION AND ANIMATION SYSTEM

### Motion Grammar: "Orbital Physics"

All motion derives from three principles:
1. **Mass** — larger elements move slower, heavier
2. **Gravity** — elements settle toward their natural position, not snap
3. **Orbital momentum** — continuous low-amplitude motion for living elements

### Temporal Hierarchy
```
instant:    0ms     — state changes without perceived delay (color toggles)
micro:      100ms   — hover glow, icon state swap
fast:       200ms   — button feedback, chip toggle
standard:   300ms   — card entrance, list item reveal
deliberate: 450ms   — screen transitions, bottom sheet
slow:       650ms   — ecosystem graph layout change
scene:      900ms–1400ms — onboarding reveals, empty-to-content
```

### Easing Curves
```
ease-standard:    cubic-bezier(0.2, 0, 0, 1.0)     — most UI transitions
ease-decelerate:  cubic-bezier(0.0, 0.0, 0.2, 1.0)  — elements entering screen
ease-accelerate:  cubic-bezier(0.3, 0.0, 1.0, 1.0)  — elements leaving screen
ease-spring:      Spring(mass:1, stiffness:400, damping:28) — bouncy confirmations
ease-orbital:     CustomSinusoidal                   — idle orbit motion
```

### Spring Behavior by Context
| Context | Spring Config |
|---------|--------------|
| Node tap expand | mass 0.8, stiffness 380, damping 26 |
| Bottom sheet open | mass 1.0, stiffness 320, damping 30 |
| Consent toggle | mass 0.5, stiffness 500, damping 22 |
| Alert appearance | mass 0.7, stiffness 450, damping 20 (slight bounce = urgency) |
| Graph settle | mass 1.4, stiffness 180, damping 35 (heavy, gravitational) |

### Screen Transition System
| Transition Type | Pattern | Duration |
|----------------|---------|----------|
| Hub → Node Detail | Shared element: node expands to full sheet | 350ms ease-decelerate |
| Hub → Vault | Fade + slide up 24dp | 300ms ease-decelerate |
| Timeline scroll | Physics-based momentum scroll | System |
| Consent toggle | Lock icon morphs, pathway flickers off | 400ms |
| SOS activation | Full-screen crimson flood fill from tap point | 500ms |
| Record open | Scale from card origin (shared element) | 320ms |
| Onboarding steps | Slide left with trailing opacity | 280ms |

### Entry Choreography (Stagger System)
```
List items: base delay 0ms, stagger 40ms per item, max 8 items staggered
Card grids: stagger 60ms, diagonal pattern (top-left first)
Graph nodes: stagger by orbital distance from center (inner first), 80ms each
Bottom sheet content: stagger 30ms after sheet settles
```

### Idle / Ambient Motion (Living UI)
- **Patient node:** Gentle scale pulse, period 3s, amplitude 2%, ease-sinusoidal
- **Connection edges:** Opacity wave traveling from center outward, period 4s
- **Node ring:** Slow rotation at 0.5 RPM for active-data nodes
- **Alert nodes:** Faster pulse period (1.5s), amplitude 4% — urgency encoded in motion speed
- **Background stars/particles (subtle):** Slow parallax drift on scroll, depth layers 0.1x and 0.05x scroll velocity

### Haptic Strategy
| Event | Haptic Pattern |
|-------|---------------|
| Standard button tap | Light impact (1x) |
| Confirmation / success | Medium + soft (2x quick) |
| Consent grant | Heavy single punch — feels significant |
| Consent revocation | Medium x2 with pause — "unlocking" feel |
| Alert arrival | Medium + pause + medium (attention pattern) |
| SOS hold progress | Escalating continuous pattern (light→medium→heavy) |
| SOS activated | Heavy x3 rapid — unmistakable |
| Error | Soft double (non-alarming, informational) |
| Medication reminder | Single medium (consistent, learnable) |

### Parallax / Depth Rules
- Hub ecosystem graph: Three depth layers (background stars 0.05x, mid-orbit labels 0.15x, foreground nodes 1x)
- Screen header: Collapses with 0.6x parallax rate vs. scroll (subtle)
- Bottom sheet: Background graph continues at reduced opacity (blurred) — depth maintained
- Never use parallax on critical medical information (too distracting)

### Hook Moments (Emotional Retention)
1. **First hub load:** All nodes fly in from orbit completing the constellation (onboarding afterglow)
2. **Lab result arrives:** Relevant lab node pulses brilliantly, notification badge has a brief particle burst
3. **Consent granted:** Data pathway animates as a flowing stream from patient node to actor node
4. **Medication adherence streak:** Streak badge pulses and expands briefly on 7-day milestone
5. **Teleconsult connects:** Video tiles fade in with a brief chromatic aberration (premium cinematic feel)
6. **Emergency card deactivated:** Crimson flood reverses back to normal — visible "safe now" transition
7. **Record added:** Record icon in vault tab shows brief stack animation (doc slides onto pile)

---

## 6. SIGNATURE INTERACTION: THE LIVING ECOSYSTEM GRAPH

### Concept
The ecosystem graph is Swasthio's most distinctive UI element. It is not an infographic — it is a **live, interactive, consent-aware visualization of the patient's health network.**

### Visual Composition
- **Center node:** 56dp circle containing patient avatar, surrounded by a double ring:
  - Inner ring: health status color (green/amber/red)
  - Outer ring: rotating dashes representing active data flows
- **Actor nodes:** 40dp circles at orbital distances (inner orbit: most-active actors, outer orbit: less-frequent), each with category icon and subtle glow matching category color
- **Connection edges:** Bezier curves, not straight lines, stroke-width proportional to data-flow frequency (1dp–4dp), animated opacity wave traveling outward (data flowing)
- **Consent state encoding:**
  - Active consent: solid edge, flowing animation
  - Pending consent: dashed edge, slower pulse
  - No consent: very faint dotted edge — actor exists but no data channel
  - Revoked: edge fades out with particle dissipation

### GraphPhysics
- **D3-force inspired:** Nodes have repulsion (prevent overlap), edges have attraction (pull connected nodes closer), center gravity (keep patient centered)
- **Force simulation:** Runs at 30fps idle, 60fps during interaction
- **Drag gesture:** Any node can be repositioned; returns to calculated position on release (with spring)
- **Pinch-zoom:** Graph zooms in/out; labels appear/hide based on zoom level

### Data Flow Animation
- Particles travel along connection edges when data is synced (lab sends result → particle travels from lab node to patient node)
- Particle color matches data type (amber for lab result, teal for medication update, azure for message)
- Batch events: brief burst of particles, not one-per-item

### Interaction States
1. **Idle:** Gentle ambient orbit rotation, pulsing center node
2. **Node hover (long press):** Node scales to 1.2x, edge highlights, tooltip appears above node
3. **Node tap:** Node expands into bottom sheet (shared element transition — node grows to become the sheet header)
4. **Consent tap (from sheet):** Returns to graph view; consent pathway animates accordingly
5. **Alert state:** Affected node enters distress pulse (rapid amplitude), edge turns amber/red
6. **Offline:** All edges dim to 20% opacity, a faint "no signal" ring appears around center node

---

## 7. FLUTTER BUILD BLUEPRINT

### Architecture: Feature-First Clean Architecture

**Rationale:** Medical apps require strict domain separation (HIPAA-analogous principles), testable business logic, and independent feature scalability. Feature-first over layer-first prevents cross-domain coupling as the team scales.

```
Pattern: Feature Modules + Clean Architecture per module
State: Riverpod 2.x (ref-based, compile-safe, testable)
Routing: go_router with named routes and shell routes
DI: Riverpod providers (no separate DI framework needed)
```

### Folder Structure

```
swasthio/
├── lib/
│   ├── main.dart                          # Entry point
│   ├── app.dart                           # MaterialApp + theme + router
│   │
│   ├── core/
│   │   ├── design/                        # Design system package
│   │   │   ├── tokens/
│   │   │   │   ├── colors.dart            # SwasthioColors
│   │   │   │   ├── typography.dart        # SwasthioTypography
│   │   │   │   ├── spacing.dart           # SwasthioSpacing
│   │   │   │   ├── radius.dart            # SwasthioRadius
│   │   │   │   ├── shadows.dart           # SwasthioShadows
│   │   │   │   └── motion.dart            # SwasthioMotion (durations, curves)
│   │   │   ├── theme/
│   │   │   │   ├── app_theme.dart         # ThemeData builder
│   │   │   │   └── theme_extensions.dart  # Custom ThemeExtension tokens
│   │   │   └── components/                # Shared atomic components
│   │   │       ├── buttons/
│   │   │       ├── cards/
│   │   │       ├── inputs/
│   │   │       ├── badges/
│   │   │       ├── indicators/
│   │   │       └── charts/
│   │   │
│   │   ├── routing/
│   │   │   ├── app_router.dart            # go_router config
│   │   │   └── routes.dart                # Route name constants
│   │   │
│   │   ├── network/
│   │   │   ├── api_client.dart            # Dio instance + interceptors
│   │   │   ├── auth_interceptor.dart      # Token injection + refresh
│   │   │   └── network_info.dart          # Connectivity check
│   │   │
│   │   ├── storage/
│   │   │   ├── local_db.dart              # Isar or Drift setup
│   │   │   └── secure_storage.dart        # flutter_secure_storage wrapper
│   │   │
│   │   ├── auth/
│   │   │   ├── auth_provider.dart         # Auth state Riverpod provider
│   │   │   ├── biometric_service.dart
│   │   │   └── session_manager.dart
│   │   │
│   │   ├── error/
│   │   │   ├── failures.dart              # Sealed failure types
│   │   │   └── error_handler.dart
│   │   │
│   │   └── utils/
│   │       ├── date_utils.dart
│   │       ├── crypto_utils.dart          # E2E encryption helpers
│   │       └── extensions.dart
│   │
│   ├── features/
│   │   ├── onboarding/
│   │   │   ├── data/
│   │   │   │   ├── onboarding_repository_impl.dart
│   │   │   │   └── onboarding_api.dart
│   │   │   ├── domain/
│   │   │   │   ├── onboarding_repository.dart
│   │   │   │   └── usecases/
│   │   │   └── presentation/
│   │   │       ├── screens/
│   │   │       │   ├── welcome_screen.dart
│   │   │       │   ├── intent_selection_screen.dart
│   │   │       │   ├── phone_verification_screen.dart
│   │   │       │   ├── biometric_setup_screen.dart
│   │   │       │   ├── consent_screen.dart
│   │   │       │   ├── health_profile_screen.dart
│   │   │       │   ├── network_invite_screen.dart
│   │   │       │   └── onboarding_complete_screen.dart
│   │   │       └── providers/
│   │   │           └── onboarding_provider.dart
│   │   │
│   │   ├── hub/                           # Ecosystem graph home
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │       ├── screens/
│   │   │       │   └── hub_screen.dart
│   │   │       ├── widgets/
│   │   │       │   ├── ecosystem_graph.dart       # Signature widget
│   │   │       │   ├── patient_node.dart
│   │   │       │   ├── actor_node.dart
│   │   │       │   ├── connection_edge.dart
│   │   │       │   ├── graph_physics_controller.dart
│   │   │       │   └── command_ring.dart
│   │   │       └── providers/
│   │   │
│   │   ├── timeline/
│   │   ├── care_team/
│   │   ├── vault/
│   │   ├── appointments/
│   │   ├── labs/
│   │   ├── medications/
│   │   ├── insurance/
│   │   ├── emergency/
│   │   ├── community/
│   │   └── settings/
│   │
│   └── shared/
│       ├── models/                        # Cross-feature domain models
│       │   ├── patient.dart
│       │   ├── actor.dart
│       │   ├── care_event.dart
│       │   ├── consent_grant.dart
│       │   └── medication.dart
│       └── widgets/
│           ├── swasthio_scaffold.dart     # Base scaffold with nav
│           ├── orbital_loader.dart        # Loading indicator
│           └── empty_state.dart
│
├── packages/
│   └── swasthio_design/                   # Publishable design system package
│       ├── lib/
│       │   └── swasthio_design.dart
│       └── pubspec.yaml
│
├── test/
│   ├── unit/
│   ├── widget/
│   └── integration/
│
└── assets/
    ├── fonts/
    │   ├── Sora/
    │   ├── Inter/
    │   └── JetBrainsMono/
    ├── icons/                             # Custom SVG medical icons
    ├── animations/                        # Lottie JSON files
    └── images/
```

---

## 8. RECOMMENDED FLUTTER/DART STACK

| Role | Package | Version | Rationale |
|------|---------|---------|-----------|
| **Navigation** | `go_router` | ^14.0 | Shell routes, deep links, auth guards, type-safe params |
| **State Management** | `flutter_riverpod` | ^2.5 | Compile-safe, testable, no boilerplate, built for Flutter |
| **Code Generation** | `riverpod_annotation` + `freezed` | Latest | Immutable models, union types for states |
| **Networking** | `dio` | ^5.4 | Interceptors, cancel tokens, multipart |
| **API Serialization** | `json_serializable` + `retrofit` | Latest | Type-safe API generation |
| **Local Database** | `isar` | ^3.1 | Fastest Flutter DB, type-safe, great for offline-first |
| **Secure Storage** | `flutter_secure_storage` | ^9.0 | AES on Android, Keychain on iOS |
| **Biometrics** | `local_auth` | ^2.2 | Face ID + Fingerprint, fallback PIN |
| **Charts/Viz** | `fl_chart` | ^0.68 | Flexible dark-mode charts, custom painters |
| **Graph/Network viz** | Custom `CustomPainter` + `InteractiveViewer` | — | No package matches quality target; build graph natively |
| **Animation** | `flutter_animate` | ^4.5 | Chainable, replaces most Tween boilerplate |
| **Lottie** | `lottie` | ^3.1 | Onboarding + celebration animations |
| **Typography** | `google_fonts` or local assets | — | Local assets preferred for HIPAA environments (no CDN) |
| **Camera/Video** | `agora_rtc_engine` | ^6.x | Teleconsult; enterprise-grade video SDK |
| **Image Viewer** | `photo_view` | ^0.15 | Pinch-zoom records/imaging viewer |
| **PDF** | `flutter_pdfview` | ^1.3 | Inline PDF record viewing |
| **Connectivity** | `connectivity_plus` | ^6.0 | Offline detection |
| **Push Notifications** | `firebase_messaging` | ^15.0 | FCM for all notification types |
| **Analytics** | `firebase_analytics` | ^11.0 | Event tracking |
| **Crash Reporting** | `firebase_crashlytics` | ^4.0 | Production crash monitoring |
| **Deep Links** | `app_links` | ^6.0 | Universal links + app links |
| **Permissions** | `permission_handler` | ^11.3 | Runtime permissions |
| **Haptics** | `haptic_feedback` (Flutter built-in) | — | Native haptic patterns |
| **Testing: Unit/Widget** | `flutter_test` + `mocktail` | — | Mock-friendly with Riverpod |
| **Testing: Integration** | `patrol` | ^3.0 | Deep integration testing, native interaction |
| **Linting** | `flutter_lints` + `custom_lint` | — | Consistent code quality |

---

## 9. CODING STANDARDS & QUALITY GATES

### Coding Standards
- **Strict null safety** enforced; no `!` force-unwrap without documented rationale
- **Immutable models** via `freezed`; no mutable data classes
- **No business logic in widgets** — all logic in Riverpod providers/notifiers
- **Feature boundaries enforced** — features may not import from sibling features; only from `core/` and `shared/`
- **Naming:** `snake_case` files, `PascalCase` classes, `camelCase` variables; no abbreviations in public APIs
- **No hardcoded strings** — all user-facing strings in `/l10n/` for i18n readiness
- **Security:** No sensitive data in widget state; use secure storage for all auth tokens; never log PII

### Performance Budgets
| Metric | Target | Hard Limit |
|--------|--------|-----------|
| App cold start | < 1.8s (device mid-range) | 2.5s |
| Screen transition | 60fps, < 16ms/frame | < 4 jank frames per 300ms |
| Ecosystem graph (idle) | 60fps | 30fps minimum |
| Image/PDF load | < 800ms first frame | 2s |
| API response (critical path) | < 400ms | 1.5s |
| Memory (steady state) | < 180MB RSS | 280MB |
| App binary size | < 30MB install | 50MB |

### Accessibility Targets
- **WCAG AA** contrast ratios on all text/icon combinations
- All interactive elements minimum 44x44dp touch target
- Screen reader (TalkBack/VoiceOver) — all elements semantically labeled
- Motion reduction: all animations respect `MediaQuery.reduceMotion`
- No color-only information encoding (always + icon or text)
- Keyboard navigation complete for all primary flows

### Test Strategy
```
Unit tests:    All use cases, repositories, providers — target 90% coverage
Widget tests:  All design system components + critical screen states
Integration:   Critical flows (onboarding, consent, SOS, medication schedule)
Golden tests:  Design system components + theme variants for regression
Performance:   Frame time measurement on ecosystem graph (automated)
```

### Release Readiness Checklist
- [ ] All flows manually tested on iOS (latest) + Android (API 28+)
- [ ] Performance budgets met on mid-range test device
- [ ] Accessibility audit passed (Accessibility Scanner + manual VoiceOver)
- [ ] All API endpoints using HTTPS + certificate pinning
- [ ] Secure storage used for all auth tokens
- [ ] No PII in crash reports (Crashlytics data scrubbing configured)
- [ ] Push notification permissions flow tested on cold install
- [ ] Offline mode tested with 10+ min airplane mode scenario
- [ ] App signing configured for both platforms
- [ ] Privacy policy + Terms links present in onboarding

---

## 10. PHASE 1 IMPLEMENTATION PLAN

### MVP Screen Subset (Highest Strategic Value)
1. Onboarding (Welcome → Phone Verify → Biometric → Consent → Health Profile → Complete)
2. Hub (Ecosystem Graph — core identity screen)
3. Timeline (Unified care timeline)
4. Medications (Schedule + Adherence — daily engagement driver)
5. Emergency Card (Trust + retention — "in case of emergency" hook)

### Week-by-Week Milestones

#### Week 1–2: Foundation
- Flutter project setup with all core dependencies
- Design system implementation (colors, typography, spacing, theme)
- Core routing scaffold (go_router with auth guard)
- Riverpod setup + base provider patterns
- API client (Dio) + auth interceptor
- Local DB (Isar) schema for core models
- CI pipeline (GitHub Actions: analyze, test, build)

#### Week 3–4: Onboarding Flow
- Welcome splash with animation
- Intent selection screen
- Phone verification + OTP UI
- Biometric setup screen
- Consent framework screen (all toggles + expansion)
- Health profile creation
- Onboarding complete with graph reveal animation

#### Week 5–6: Ecosystem Hub (Phase 1)
- CustomPainter-based graph implementation
- Patient center node with ambient animation
- Actor nodes (static positions, no physics yet)
- Connection edges with animated flow
- Node tap → bottom sheet expansion
- Command ring widget
- Health summary strip

#### Week 7–8: Timeline + Medications
- Unified timeline screen with staggered entry
- Timeline event detail
- Medication schedule screen (daily view)
- Medication detail
- Adherence ring widget
- Drug interaction warning states

#### Week 9: Emergency Card + Polish
- Emergency card (no-auth screen)
- SOS hold button implementation
- Performance profiling pass (frame timing)
- Motion choreography pass (entry animations)
- Design QA pass (pixel-level vs spec)

#### Week 10: Testing + Release Prep
- Unit tests for all providers
- Widget tests for design system
- Integration test for onboarding flow
- Accessibility audit
- Release build configuration

### Risk Register

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|-----------|
| Ecosystem graph performance on low-end devices | Medium | High | Canvas-based painter with LOD (fewer details at 30fps); particle system disabled on mid-range |
| Teleconsult SDK integration complexity | High | Medium | Defer to Phase 2; Phase 1 uses simulated session room |
| FHIR/HL7 API integration delays | High | Medium | Mock data layer from Day 1; real API swapped behind repository interface |
| biometric API fragmentation (Android OEM) | Medium | Low | `local_auth` handles this; PIN fallback always available |
| Font licensing for offline use | Low | Low | Use Inter (OFL) + Sora (OFL) — both open license |
| Push notification delivery reliability | Medium | Medium | Implement in-app notification center as backup |

### What to Code First in Flutter (Correct Foundation Order)

```
1. SwasthioColors + SwasthioTypography tokens (no theme yet — pure constants)
   WHY: Everything depends on this; wrong now = global rework later

2. app_theme.dart (ThemeData from tokens)
   WHY: Lock the dark mode theme before any screens are built

3. app_router.dart (go_router + shell routes)
   WHY: Navigation architecture is hardest to change later

4. Base providers (Riverpod setup + auth state provider)
   WHY: Auth guard wraps all navigation — must exist for any screen routing

5. SwasthioScaffold widget
   WHY: All screens inherit this; defines nav chrome, FAB position, background

6. Onboarding screens (no API needed — pure UI + local state)
   WHY: Deploy-safe, validates the design system end-to-end on real device

7. Ecosystem graph CustomPainter (patient node only, no edges)
   WHY: Core identity; validates performance budget early

8. Riverpod + Isar integration for patient model
   WHY: Core data flow; everything else reads patient context

9. Remaining Phase 1 screens using established patterns
10. Test coverage + CI integration
```

---

*Document version: 1.0 | Swasthio Product Design + Engineering Specification*
*Architecture: Feature-First Clean Architecture + Riverpod + go_router*
*Design Language: Orbital Dark*
