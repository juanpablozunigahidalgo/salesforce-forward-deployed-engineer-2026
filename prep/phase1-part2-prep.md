# Phase 1 — Part II Prep (Danske/AWS → Salesforce FDE)
**Deck:** `salesforce-fde-interview-deck.html` (Part II slides updated)  
**Live demo:** https://d32wpenppszr7s.cloudfront.net/  
**Video:** https://drive.google.com/file/d/1ak3JoX5-HpjYj6q8udTHk0W4rvMZDyHx/view

---

## A) Gap analysis (antes → después)

| # | Gap vs arquitecto / checklist SF | Estado previo | Fix en Phase 1 |
|---|----------------------------------|---------------|----------------|
| 1 | Problem + *how I arrived* (org view) | Débil; sonaba a “caso bank real” | Slide 1: honesty banner + stakeholders por rol + 4-step “how I arrived” |
| 2 | Honestidad MVP 2 semanas / no engagement bank | Implícito / fácil de malinterpretar | Banner explícito + métricas “Mock→Real Path” |
| 3 | Technical → business simple | Diagrama OK, poca traducción | Slide 2: columnas Picked / Ruled Out / Business Translation |
| 4 | Multi-agent / sub-agents orchestration | Mencionado, poco enfatizado | Slide 2: “Sub-Agent Actions” + “LLM never writes DB” |
| 5 | Development cycle + quién participó | Ciclo OK; “who” faltaba | Slide 3: Who involved (solo + personas) |
| 6 | Non-determinism / guardrails | Bueno | Reforzado: consent · 0.9 · VERIFIED · idempotent PK |
| 7 | Deploy / monitor / path to ship | Mezclaba “prod bank” con MVP | Slide 4: “Live now” vs “Bank KPIs next” + P1–P4 |
| 8 | Stakeholder friction | Una línea | Conservado + framing black-box |
| 9 | Salesforce / Agentforce mapping | Existía, poco “hiring signal” | Slide 5: tabla mental AWS→SF + close “transfer not restart” |
| 10 | What I’d do differently | OK | CRM coupling + eval harness day 1 |

---

## B) Storyboard 10 minutos

| Min | Slide | DECIR | NO DECIR |
|-----|-------|-------|----------|
| 0:00–0:20 | 1 | “This was a 2-week competitive MVP, production-shaped for Nordic banking.” | “I worked inside Danske Bank.” |
| 0:20–1:10 | 1 | Org why: Forward ’28 + AWS 2024; pain = KYC friction; stakeholders = Product / Risk / Platform | Inventar KPIs internos del banco |
| 1:10–2:00 | 1 | How I arrived: bottleneck → chatbots fail → agent + deterministic tools | Empezar por Lambda/Bedrock |
| 2:00–3:20 | 2 | Walk L→R diagram once; “Bedrock talks; Lambdas decide & write” | Listar todos los servicios AWS |
| 3:20–4:00 | 2 | Picked vs ruled out + “mocks behind production contracts” | “We use real MitID today” |
| 4:00–5:00 | 3 | 14-day cycle in 4 beats; solo ownership | Pedir crédito de un team bank |
| 5:00–6:00 | 3 | Guardrails: schema · confidence · VERIFIED · idempotent | “LLM is always accurate” |
| 6:00–7:00 | 4 | Live CloudFront; what I watch now | “It’s in bank production monitoring” |
| 7:00–7:30 | 4 | Path P1–P4; black-box friction answer | Prometer fechas de go-live bank |
| 7:30–9:20 | 5 | AWS→Agentforce mapping; AWS keeps heavy vision; Data 360 unifies | “I already master Apex/Agentforce in prod” |
| 9:20–10:00 | 5 | Differently + close: “transfer, not restart → faster revenue” | Apologize for being “only AWS” |

**Si vas corto:** corta Path P2/P3. **Si vas largo:** corta Ruled Out.

---

## D) Speaker script (~10 min, ~1400 palabras ≈ 10 min @ 140 wpm)

### Slide 1 — Problem & how I arrived (~2:00)

“I’ll walk you through a production-*shaped* agentic system I built end-to-end — and I’ll be precise about scope.

This was a **two-week competitive architectural MVP** in November 2025 for a GenAI Lead Developer selection. It is **not** an onsite Danske Bank engagement. I contextualized it for Nordic retail banking — specifically the onboarding and identity-verification friction that sits in front of any credit conversation.

**Why the organization would care:** Danske’s Forward ’28 agenda is about simpler, more efficient digital banking, and in March 2024 they announced a multi-year AWS cloud partnership. So the strategic question is: can we prove a serverless GenAI pattern that is fast for Product, defensible for Risk, and native to AWS for Platform?

The **business pain** — and here I’m using a conservative industry framing, not an internal bank KPI — is that KYC and onboarding still lean on static forms and manual review. Applicants experience *days*, not *minutes*. Drop-off is expensive. Compliance cannot accept a black-box model writing to a customer ledger.

**How I arrived at the solution:** First I framed the real bottleneck — identity proofing and registration — because loan chat without verified identity is theater. Second, I ruled out naïve chatbots: unconstrained LLMs invent policy and cannot safely write identity records. Third, I set the design mandate: conversational guidance *plus* deterministic, IAM-scoped tool actions with explicit GDPR consent. Fourth, I built it solo as a live CloudFront demo with mocked OCR and Nordic registries behind the *same contracts* production adapters would use.”

### Slide 2 — Architecture (~2:00)

“Left to right: the customer uses a React UI on CloudFront — consent and ID upload happen there. Amazon Bedrock Agent handles conversation, intent, and slot filling — but it **never writes to the database**. An Orchestrator Lambda is the control plane: schema checks, step gates, routing. Then three child Lambdas act as **sub-agent actions**: extract ID fields from S3, verify identity, create customer in DynamoDB. Each function has its own least-privilege IAM role — extract cannot write the customer profile.

**What I picked:** orchestrator plus specialized actions, serverless and stateless. **What I ruled out:** a monolithic ‘do everything’ prompt with write access, and always-on containers that burn idle cost and widen blast radius.

**Business translation:** Product gets a guided chat that still completes registration. Risk gets deterministic gates and an audit path. Finance gets pay-per-request scale.

**Honesty boundary:** extraction and registry checks are mocked in the MVP. The architecture is production-shaped; Textract and MitID/BankID would plug in behind the same interfaces.”

### Slide 3 — Cycle & non-determinism (~2:00)

“Fourteen days. Days 1–3: domain and contracts — consent gates, DynamoDB key design `country#nationalId`, Action Group schemas locked. Days 4–8: build the three Lambdas, React upload, Bedrock instructions, IAM. Days 9–11: break it — blurry IDs, out-of-order turns, prompt injection, missing consent, duplicate register. Days 12–14: ship on CloudFront, harden IAM, verify the path end-to-end.

I was the sole builder. Stakeholders were **role personas** — Product, Risk, Platform — because this was a competition, not a bank project team.

**Non-determinism:** Bedrock only emits typed tool payloads; the orchestrator validates before invoke. Consent must be YES. Extraction confidence below 0.9 forces re-upload. Registration runs only if status is VERIFIED. Writes are idempotent with `attribute_not_exists(PK)`. Failures get structured retry — human-in-the-loop ready.”

### Slide 4 — Deploy & path to ship (~1:30)

“The MVP is live on CloudFront today — I can demo the flow. What I watch now: Lambda errors, latency, failed extract/verify paths, duplicate attempts, Bedrock tool failures. Bank-grade KPIs I’d add: funnel by step, confidence distribution, escalation rate, cost per successful onboard.

**Path to ship** for a Nordic bank — proposed, not claimed delivered: P1 swap mocks for Textract and eID authorities; P2 multi-region and localization; P3 credit pre-approval via deterministic core APIs — not LLM math; P4 couple verified customers into CRM and case management — that’s the Salesforce bridge.

**Friction:** Compliance fears the black box. My answer is always the same — the model is the front door; decisions and writes stay in auditable actions.”

### Slide 5 — Salesforce mapping (~2:30)

“One honest change: I would couple CRM from day one, and I would stand up an eval harness with a golden Nordic ID set before prompt iteration.

**How this maps to Salesforce:** Bedrock Agent becomes an Agentforce agent with scoped Topics. The orchestrator and child Lambdas become Actions — Flows, Apex, External Services — same sub-agent idea. Consent and policy gates become Trust Layer plus deterministic Flows. Profile state moves toward Data 360 and Financial Services Cloud; heavy document vision can stay on AWS and be invoked as an Action; Zero-Copy keeps hyperscale data connected to Customer 360.

**Why hire me for this:** I already run the Forward Deployed pattern — business problem, multi-agent orchestration, deterministic actions, auditability, live demo in days. Moving that onto Agentforce is a **transfer, not a restart** — which is how you get customer outcomes and revenue impact faster.”

*[Stop. Smile. “Happy to go deeper on any layer — or show the live demo.”]*

---

## E) Q&A dura (8–10) — respuestas cortas

**1. “Was this actually deployed at Danske Bank?”**  
No. Two-week competitive MVP contextualized for Danske/Nordic KYC. Live on my AWS/CloudFront. Architecture intentionally production-shaped.

**2. “So the OCR and registries aren’t real — isn’t that fake?”**  
Mocks sit behind stable contracts. In a bank engagement I’d swap adapters (Textract, MitID/BankID) without redesigning orchestration or IAM boundaries. That’s how I ship MVPs that survive contact with reality.

**3. “Why not let the LLM write to DynamoDB?”**  
Blast radius and audit. KYC writes must be deterministic, least-privilege, and reviewable. The LLM proposes; code disposes.

**4. “How do you prevent prompt injection from registering a fake customer?”**  
Consent gate, schema validation, verify status must be VERIFIED, idempotent PK, and extract/verify are code paths — not free-text trust. Injection can annoy the chat; it shouldn’t pass the gates.

**5. “What’s the unit economics story?”**  
Serverless pay-per-request: low idle cost, elastic on campaigns. I’d track cost per successful onboard and p95 per action as first-class KPIs.

**6. “How would you do this on Agentforce in week 1?”**  
Topic map for Onboarding; Actions for extract/verify/register (Flow/Apex/External); Trust Layer on; mock external eID until credentials arrive; sandbox demo by day 10. Same orchestration muscle.

**7. “Where does AWS still belong if Salesforce is the engagement layer?”**  
Heavy document vision and some hyperscale processing stay on AWS; Agentforce owns conversation + CRM actions; Data 360 / Zero-Copy unifies the customer view.

**8. “What broke during the build?”**  
Out-of-order turns and low-quality uploads. Fixed with stricter session state in agent instructions, confidence threshold, and exact upload trigger phrase for the UI.

**9. “How fast can you ramp on Agentforce if you’re stronger on AWS?”**  
I already earned multiple cloud/AI certs across AWS/OCI in ~12 months; I’m on Agentforce Trailhead now. Pattern transfer is the ramp — Topics/Actions ≈ Agent/tools I already shipped.

**10. “If Compliance says no GenAI for onboarding, what do you do?”**  
Don’t force Agentforce on a pure form workflow. Offer deterministic Flow/Apex for the gated writes; optionally keep GenAI only for guidance/FAQ with no write path — or say no to the use case.

---

## Frases a evitar (anticipo Phase 3)

- “I built this in production for Danske Bank”
- “The AI verifies identity”
- “We use real MitID / BankID”
- “100% accurate extraction”
- “I already know Apex/Agentforce deeply in production” (di: ramping fast / pattern transfer)
- “Black-box is fine if the model is good”

---

## Cómo practicar esta noche

1. Abrir `salesforce-fde-interview-deck.html` en Chrome.
2. Ir a slide Part II (flechas / N = notes).
3. Hablar el script **una vez con timer 10:00**.
4. Repetir solo Slide 1 + Slide 5 (apertura y cierre = lo que el arquitecto quiere oír).
5. Ensayar respuestas 1, 3, 6, 7 en voz alta.
