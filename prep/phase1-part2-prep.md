# Phase 1 — Part II Prep (simplified for business + technical panel)
**Deck:** `deck/salesforce-fde-interview-deck.html` (Part II = 4 slides)  
**Live demo:** https://d32wpenppszr7s.cloudfront.net/  
**Video:** https://drive.google.com/file/d/1ak3JoX5-HpjYj6q8udTHk0W4rvMZDyHx/view

---

## Storyboard 10 minutos (versión comercial)

| Min | Slide | DECIR | NO DECIR |
|-----|-------|-------|----------|
| 0:00–0:25 | 1 | “2-week competitive MVP, shaped for Danske/Nordic under their AWS strategy.” | “I worked inside Danske Bank.” |
| 0:25–2:00 | 1 | Bank needed fewer humans answering credit questions + safe ID onboarding | Empezar por Lambda/Bedrock |
| 2:00–4:30 | 2 | Journey: Ask → Upload ID → Extract → Verify bank+Nordic → Register | Listar todos los servicios |
| 4:30–7:00 | 3 | Light AWS stack + scale path (containerize, real eID, CRM) · prototype as reference | “Already in bank production” |
| 7:00–10:00 | 4 | AWS→Agentforce mapping · “transfer, not restart” | “I already master Apex in prod” |

---

## Speaker script (~10 min)

### Slide 1 — The bank problem (~2:00)

“I’ll walk a production-*shaped* agentic system — and I’ll be precise about scope.

This was a **two-week competitive GenAI MVP** in November 2025 for a Lead Developer selection. Not an onsite Danske engagement. The bank’s cloud strategy was AWS, so I built inside that constraint.

**The business problem in plain language:** the bank wanted to cut the human load answering the same questions about consumer loans and mortgages. Applicants needed a place to ask and get reliable answers. Second, people interested in joining the bank should be able to register by providing an ID card — and the system should check: are they already a Danske customer? do they exist in the Nordic identity systems? Ideally later: a financial-responsibility signal — I scoped that, I didn’t finish it.

Outcome they wanted: fewer manual hours, faster conversion, safer onboarding.”

### Slide 2 — What the agent does (~2:30)

“Five steps the business can follow: the customer asks credit questions in chat; if they want to join, they upload an ID; we extract structured identity data; we verify against bank systems and Nordic registries; we register only if checks pass — no duplicates.

**Design rule:** the LLM converses and guides. It never writes customer records alone. Verification and registration are deterministic steps. In the MVP, OCR and registry checks were simulated behind real contracts — honest boundary, production-shaped architecture. Live on CloudFront in 14 days.”

### Slide 3 — Build & scale (~2:30)

“Stack: Bedrock Agents for conversation, Lambdas for extract/verify/register, DynamoDB and S3 for state and images, vision/LLM to turn the ID image into JSON, React on CloudFront for the demo.

**Scale path I’d recommend next:** package into a hardened containerized runtime; swap mocks for real OCR and MitID/BankID; add dashboards and EU multi-region; keep any credit pre-check deterministic; connect the verified customer into CRM.

What happened after: the prototype was used as a **reference shape** for later build-out. My job here is to show the commercial steps I took — and the production steps I would insist on next.”

### Slide 4 — Salesforce bridge (~2:30)

“One thing I’d change: CRM coupling from day one, and an eval harness before prompt churn.

Mapping: Bedrock → Agentforce Topics; child Lambdas → Flow/Apex/External Actions; consent gates → Trust Layer; heavy ID vision stays on AWS as an Action; customer state → Data 360.

Same FDE pattern: business problem → orchestration → deterministic actions → audit → live demo in days. On Agentforce that’s a **transfer**, not a restart.”

---

## Hard honesty lines (memorize)

1. Competitive MVP — not Danske production engagement.  
2. OCR / Nordic / bank checks mocked behind contracts.  
3. Financial-responsibility check was ideal, not delivered.  
4. Prototype became a reference for later scale — containerize, real eID, operate, CRM.  
5. LLM talks; deterministic tools decide and write.
