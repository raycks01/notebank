-- Ward notes template bank: database setup
-- Paste this whole thing into Supabase > SQL Editor > New query, then click Run.

create table if not exists public.templates (
  id text primary key,
  title text not null,
  cat text not null default 'other',
  body text not null default '',
  updated_at timestamptz not null default now()
);

alter table public.templates enable row level security;

-- Anyone with the website link can view, add, edit and delete templates
create policy "public read"   on public.templates for select to anon using (true);
create policy "public insert" on public.templates for insert to anon with check (true);
create policy "public update" on public.templates for update to anon using (true) with check (true);
create policy "public delete" on public.templates for delete to anon using (true);
grant select, insert, update, delete on public.templates to anon;

-- Starter templates
insert into public.templates (id, title, cat, body) values
($tpl$b-adm-gen$tpl$, $tpl$General medical admission$tpl$, $tpl$admission$tpl$, $tpl$ADMISSION NOTE — General Medicine
Date/time: ___   Clerked by: ___ (PGY_)   Discussed with: ___ (Reg/SMO)
Referral source: ED / GP / Clinic / Transfer

PRESENTING COMPLAINT
___

HISTORY OF PRESENTING COMPLAINT
- Onset / duration: ___
- Character / severity / progression: ___
- Associated symptoms: ___
- Relevant negatives: ___
- Treatment so far (incl. ED / ambulance): ___

SYSTEMS REVIEW
CVS ___ | Resp ___ | GI ___ | GU ___ | Neuro ___ | MSK/Skin ___

PAST MEDICAL HISTORY
1. ___

PAST SURGICAL HISTORY
___

MEDICATIONS (reconciled with: patient / GP list / community pharmacy / ___)
- ___

ALLERGIES / ADRs: ___ (reaction: ___)

SOCIAL HISTORY
Lives ___ with ___. Stairs: ___
Mobility: ___ (aids: ___). ADLs: independent / assisted (___)
Supports / services: ___
Smoking: ___  Alcohol: ___ std drinks/wk  Other substances: ___
Occupation: ___  Driving: ___

FAMILY HISTORY
___

COLLATERAL HISTORY (from ___)
___

EXAMINATION
Obs: HR ___ BP ___/___ RR ___ SpO2 ___% on ___ T ___ EWS ___ GCS ___ BGL ___
General: ___
CVS: ___
Resp: ___
Abdo: ___
Neuro: ___
Other: ___

INVESTIGATIONS
Bloods: Hb ___ WCC ___ Plt ___ | Na ___ K ___ Cr ___ (eGFR ___) | CRP ___ | LFTs ___ | Other ___
VBG/ABG: ___
ECG: ___
Imaging: ___
Micro: ___

IMPRESSION
___-year-old with ___ presenting with ___.
Working diagnosis: ___
Differentials: ___

PLAN
1. ___
2. ___
3. ___
Medications: charted ___ / withheld ___
VTE prophylaxis: ___
Fluids / diet: ___
Obs / monitoring: ___ (escalation per EWS)
Resuscitation status / treatment ceiling: ___ (discussed with ___)
Estimated discharge date: ___   Barriers to discharge: ___$tpl$),
($tpl$b-adm-older$tpl$, $tpl$Older adult / falls admission$tpl$, $tpl$admission$tpl$, $tpl$ADMISSION NOTE — Older adult / fall
Date/time: ___   Clerked by: ___   Discussed with: ___

PRESENTING COMPLAINT
Fall / ___

FALL HISTORY
- Circumstances (time, activity, location): ___
- Prodrome (dizziness, palpitations, chest pain, LOC): ___
- Witnessed: Y / N   Long lie: Y / N (___ hrs)
- Head strike: Y / N   Anticoagulated: Y / N
- Injuries: ___
- Previous falls (last 12 months): ___

PAST MEDICAL HISTORY
___

MEDICATIONS (falls-risk meds flagged: sedatives, antihypertensives, diuretics, anticholinergics, opioids)
___

ALLERGIES: ___

FUNCTIONAL BASELINE
Clinical Frailty Scale: ___
Mobility / aids: ___   Transfers: ___
ADLs: ___   IADLs: ___
Cognition baseline: ___ (collateral from ___)
Lives: ___   Supports / home care: ___   Advance care plan / EPOA: ___

EXAMINATION
Obs: HR ___ BP lying ___/___ standing ___/___ (symptoms: ___) RR ___ SpO2 ___ T ___ GCS ___ BGL ___
4AT: ___   Delirium: Y / N
Injury survey: ___
CVS / Resp / Abdo / Neuro: ___
Gait (if safe): ___

INVESTIGATIONS
Bloods: FBC ___ U&E ___ CK ___ CRP ___ Ca/Mg/PO4 ___ Other ___
ECG: ___   Imaging: ___

IMPRESSION
___

PLAN
1. Cause of fall: ___
2. Injuries: ___
3. Medication review / deprescribing: ___
4. Delirium prevention: ___
5. Physio / OT referral: ___
6. Treatment ceiling / resus status: ___
EDD: ___   Discharge destination: ___$tpl$),
($tpl$b-adm-surg$tpl$, $tpl$Acute surgical admission$tpl$, $tpl$admission$tpl$, $tpl$ADMISSION NOTE — Acute Surgery
Date/time: ___   Clerked by: ___   Discussed with: ___ (Reg/SMO)

PRESENTING COMPLAINT
___

HISTORY
- Pain (SOCRATES): ___
- N/V: ___  Bowels: ___ (last BO ___, flatus ___)
- Urinary: ___   Fever / rigors: ___
- Last oral intake: food ___ fluids ___
- (If relevant) LMP / pregnancy possible: ___

PMHx / PSHx: ___
Anaesthetic history / family anaesthetic issues: ___
MEDICATIONS (anticoagulants / antiplatelets flagged): ___
ALLERGIES: ___
SOCIAL: ___

EXAMINATION
Obs: HR ___ BP ___/___ RR ___ SpO2 ___ T ___ EWS ___
Abdo: ___
Hernial orifices: ___   PR (if indicated): ___
Other: ___

INVESTIGATIONS
Bloods: FBC ___ U&E ___ LFT ___ Lipase ___ CRP ___ Lactate ___ Coags ___ G&H ___ bHCG ___
Imaging: ___

IMPRESSION
___

PLAN
1. NBM from ___ / clear fluids
2. IV access, fluids: ___
3. Analgesia / antiemetic: ___
4. Antibiotics: ___
5. Imaging / further Ix: ___
6. Theatre: booked Y / N — consent ___ , anaesthetic review ___, ASA ___
7. VTE prophylaxis: ___
8. Anticoagulant plan: ___
Resus status: ___$tpl$),
($tpl$b-wr-soap$tpl$, $tpl$Daily ward round (SOAP)$tpl$, $tpl$ward$tpl$, $tpl$WARD ROUND — Day ___ of admission
Date: ___   Consultant/Reg: ___   Scribe: ___

S: ___ (overnight events, symptoms, pain, sleep, eating/drinking, bowels, mobility)

O:
Obs: HR ___ BP ___/___ RR ___ SpO2 ___% on ___ T ___ EWS ___
Fluid balance: in ___ out ___   Weight: ___
Exam: ___
Bloods (trend): Hb ___ WCC ___ CRP ___ Na ___ K ___ Cr ___
Results / imaging: ___
Drug chart: ___ (antibiotic day ___/___, IV→oral?)
Lines / drains / catheter: ___ (still needed?)

A: ___

P:
1. ___
2. ___
3. ___
Jobs: ___
Escalation / resus status: ___
EDD: ___   Discharge barriers: ___$tpl$),
($tpl$b-wr-post$tpl$, $tpl$Post-take ward round$tpl$, $tpl$ward$tpl$, $tpl$POST-TAKE WARD ROUND
Date/time: ___   Consultant: ___   Team present: ___

Summary: ___-year-old admitted with ___ on ___.
Overnight: ___

Consultant review:
History additions: ___
Examination: ___
Results reviewed: ___

DIAGNOSIS / PROBLEM LIST
1. ___
2. ___

PLAN
1. ___
2. ___
Medications: start ___ / stop ___ / change ___
Investigations requested: ___
Referrals: ___
Allied health: physio / OT / dietitian / SW / pharmacist: ___
Resuscitation status / treatment ceiling: ___ (discussed with patient/whānau: Y / N)
EDD: ___$tpl$),
($tpl$b-wr-ah$tpl$, $tpl$After-hours / on-call review$tpl$, $tpl$ward$tpl$, $tpl$AFTER-HOURS REVIEW
Date/time: ___   Reviewed by: ___   Called by: ___ (RN)
Reason for call: ___ (EWS ___)

Background: admitted ___ with ___. Resus status: ___

Assessment:
A: ___
B: RR ___ SpO2 ___% on ___ — ___
C: HR ___ BP ___/___ CRT ___ — ___
D: GCS ___ BGL ___ Pain ___
E: T ___ — ___
Fluid balance / urine output: ___
Drug chart reviewed: ___
Results: ___

Impression: ___

Plan:
1. ___
2. ___
Escalated to: ___ at ___ — advice: ___
Review again at: ___ / call if: ___
Handed over to day team: Y / N$tpl$),
($tpl$b-wr-isbar$tpl$, $tpl$Handover (ISBAR)$tpl$, $tpl$ward$tpl$, $tpl$HANDOVER — ISBAR
I — Identify: (you) ___ ; ward/bed ___
S — Situation: ___
B — Background: admitted ___ with ___; relevant history ___; resus status ___
A — Assessment: obs ___ EWS ___; current concerns ___
R — Recommendation / jobs:
  1. ___ (by ___)
  2. ___
  Review if: ___
Outstanding results to chase: ___$tpl$),
($tpl$b-dc-full$tpl$, $tpl$Discharge summary$tpl$, $tpl$discharge$tpl$, $tpl$DISCHARGE SUMMARY
Admission: ___   Discharge: ___   Service: ___   Consultant: ___
Discharge destination: home / rest home / ___

PRINCIPAL DIAGNOSIS
___

OTHER ACTIVE PROBLEMS THIS ADMISSION
1. ___

PRESENTATION
___

PROGRESS / CLINICAL COURSE
___

KEY INVESTIGATIONS
___

PROCEDURES
___

MEDICATION CHANGES
Started: ___ (reason ___, duration ___)
Stopped: ___ (reason ___)
Changed: ___ (from ___ to ___, reason ___)
Unchanged: see discharge medication list

ALLERGIES / ADRs (new this admission?): ___

FUNCTIONAL STATUS AT DISCHARGE
Mobility: ___   Cognition: ___   Supports arranged: ___

FOLLOW-UP
Hospital: ___ clinic in ___ weeks (booked / to be booked)
Pending results: ___ (responsible clinician ___)

GP ACTIONS / REQUESTS
1. ___ (e.g. repeat bloods in ___ days)
2. ___

INFORMATION GIVEN TO PATIENT / WHĀNAU
___ ; return advice given: ___

Completed by: ___ (PGY_)   Date: ___$tpl$),
($tpl$b-dc-short$tpl$, $tpl$Short-stay discharge$tpl$, $tpl$discharge$tpl$, $tpl$SHORT-STAY DISCHARGE
Date: ___   Length of stay: ___   Consultant: ___

Diagnosis: ___
Summary: Presented with ___. Investigations ___. Treated with ___. Improved and safe for discharge.

Medication changes: none / ___
Follow-up: ___
GP to: ___
Return advice: return to ED / see GP if ___
Completed by: ___$tpl$),
($tpl$b-dc-meds$tpl$, $tpl$Medication changes block$tpl$, $tpl$discharge$tpl$, $tpl$MEDICATION CHANGES ON DISCHARGE
NEW
- ___ ___mg ___ (indication ___; duration ___; monitoring ___)
STOPPED
- ___ (reason ___)
DOSE CHANGED
- ___ from ___ to ___ (reason ___)
WITHHELD — GP to review restarting
- ___ (restart when ___)
Prescription: ___ days supplied / sent to community pharmacy
Special Authority / Pharmac funding note: ___$tpl$)
on conflict (id) do nothing;
