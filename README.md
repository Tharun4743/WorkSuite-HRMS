<div align="center">

# 🏢 Work Suite HRMS (Dayflow) — Full-Stack Workforce & Payroll Platform

### *React 19 + Express 5 Monorepo HRMS with Brevo 2-Step OTP Auth, Leave Approval Workflows & Vector PDF Payslips*

[![Live Demo](https://img.shields.io/badge/Live_Demo-worksuite--hrms-000000?style=for-the-badge&logo=render&logoColor=white)](https://worksuite-hrms.onrender.com)
[![GitHub](https://img.shields.io/badge/GitHub-Tharun4743%2FWorkSuite--HRMS-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Tharun4743/WorkSuite-HRMS)
[![React](https://img.shields.io/badge/React-19.2-61DAFB?style=for-the-badge&logo=react&logoColor=black)](https://react.dev/)
[![Express](https://img.shields.io/badge/Express-5.2-339933?style=for-the-badge&logo=express&logoColor=white)](https://expressjs.com/)
[![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL_(Supabase)-316192?style=for-the-badge&logo=postgresql&logoColor=white)](dayflow/database/schema.sql)
[![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-v4-38B2AC?style=for-the-badge&logo=tailwindcss&logoColor=white)](https://tailwindcss.com/)

<br/>

<img src="dayflow/Screenshot%20(1507).png" alt="Work Suite HRMS Dashboard Preview" width="92%" style="border-radius: 10px;" />

[Live Demo](https://worksuite-hrms.onrender.com) • [Client Manifest](dayflow/client/package.json) • [Server Manifest](dayflow/server/package.json) • [Database Schema](dayflow/database/schema.sql)

</div>

---

## 1. 📌 Problem Statement & Context

Growing organizations and hackathon engineering teams frequently struggle to coordinate people operations cleanly across fragmented tools:

1. **Fragmented HR Onboarding & Approval Tracking**: Employee registrations, department rosters, document uploads, and salary structures are scattered across spreadsheets and shared folders without structured approval queues.
2. **Manual Attendance & Leave Reconciliation**: Calculating monthly billable days, break durations, approved paid leave vs. unpaid leave deductions, and payslip generation by hand causes recurring payroll mismatches.
3. **Weak Identity & Role Segregation**: Allowing self-registered employees immediate system access without email verification or HR/Admin approval compromises payroll confidentiality.

---

## 2. 🔍 Existing Solutions & Critical Gaps

| Evaluation Dimension | Manual HR Spreadsheets | Legacy Monolithic ERPs | **Work Suite HRMS (Dayflow)** |
| :--- | :--- | :--- | :--- |
| **Account Onboarding & Verification** | ❌ Shared credentials or no OTP check | ⚠️ Rigid corporate LDAP required | ✅ **Brevo HTTPS API v3 2-Step Email OTP (`/register/send-otp`, `/verify-otp`) + HR/Admin registration approval** |
| **Shift & Break Accounting** | ❌ Manual time logs | ⚠️ Proprietary terminal hardware lock-in | ✅ **Browser check-in, break start/end & check-out APIs with interactive confirmation modal (`AttendancePage.tsx`)** |
| **Payroll & Payslip Generation** | ❌ Spreadsheet formulas & manual Word PDFs | ❌ Complex licensing tiers | ✅ **Salary-structure ledger + instant vector jsPDF/html2canvas salary slips (`/api/payroll/slip/:id`)** |
| **Deployment Architecture** | ❌ Local shared files | ❌ Multi-server JVM setups | ✅ **Single Render Node Web Service (`dayflow/server` compiling & serving Vite `dist/` in `./public`)** |

### ⚠️ Critical Limitations of Existing Alternatives:

- **Disconnected Payroll & Leave State**: Standalone leave trackers do not automatically feed approved leave counts into salary calculation runs.
- **SMTP Blocking on Cloud PaaS**: Standard SMTP ports often fail or time out on hosted PaaS containers compared to HTTPS API relays (`Brevo REST API v3` primary + Nodemailer SMTP fallback).

---

## 3. 💡 Proposed Solution & Architectural Innovation

**Work Suite HRMS (`dayflow/`)** implements a complete **React 19 + Vite 8 + Tailwind CSS v4** frontend paired with an **Express 5 + PostgreSQL** API server:

- **Two-Stage Verified Onboarding (`routes/auth.ts`, `mailer.ts`)**: Enforces 6-digit email OTP verification via **Brevo Transactional HTTPS API** (with Nodemailer SMTP fallback) followed by explicit HR/Admin registration approval (`POST /api/employees/:id/approve-registration`), guarded by HTTP-only JWT cookies/tokens, `bcryptjs`, `helmet`, `zod`, and `express-rate-limit`.
- **RBAC Portals (`dayflow/client/src/App.tsx`)**: Separates public auth views (`/login`, `/register`, `/forgot-password`), authenticated employee workspaces (`/dashboard`, `/profile`, `/attendance`, `/leave`, `/payroll`, `/notifications`), and privileged **HR/Admin** routes (`/employees`, `/employees/:id`, `/analytics`, `/reports`).
- **Attendance, Breaks, Leave & Announcements**: Tracks daily check-in/break/check-out records, live roster statuses (`/api/attendance/live-today`), leave approvals (`PUT /api/leave/:id/approve`, `PUT /api/leave/:id/reject`), Cloudinary employee document storage, and organization announcements (`POST /api/announcements`) with HTTP polling notifications.
- **Automated Payroll Engine & Vector PDF Slips**: Computes payroll ledgers (`POST /api/payroll/generate`) against employee salary structures and generates downloadable vector PDF payslips via `jspdf` + `html2canvas`.

---

## 4. ⚙️ Technical Approach & System Architecture

### 📐 High-Level Architectural Flowchart:

```mermaid
graph TD
    subgraph Client ["React 19 + Vite 8 + Tailwind v4 (`dayflow/client/`)"]
        AuthUI["Login / Brevo OTP Signup / Password Reset"]
        EmpUI["Employee Views (`/dashboard`, `/attendance`, `/leave`, `/payroll`)"]
        HRUI["HR & Admin Views (`/employees`, `/analytics`, `/reports`)"]
        ChartsPDF["Recharts Dashboards + `jsPDF` Payslip Generator"]
    end

    subgraph Server ["Express 5.2 API & Static Host (`dayflow/server/src/server.ts`, `:5000`)"]
        Security["JWT + `bcryptjs` + `helmet` + `zod` + `express-rate-limit`"]
        Modules["Routes: `/auth`, `/employees`, `/attendance`, `/leave`, `/payroll`, `/notifications`, `/analytics`, `/announcements`"]
        Mailer["Brevo HTTPS v3 API (`mailer.ts` + Nodemailer Fallback)"]
        CDN["Cloudinary v2 (`multer ^2.2.0` Avatars & Documents)"]
    end

    subgraph Database ["PostgreSQL (`dayflow/database/schema.sql`)"]
        PG[("PostgreSQL Pool (`pg ^8.23.0`) — 10 Core Tables")]
    end

    AuthUI --> Security
    EmpUI --> Security
    HRUI --> Security
    EmpUI --> ChartsPDF
    Security --> Modules
    Modules --> PG
    Modules --> Mailer
    Modules --> CDN
```

### 📡 Verified REST API Surface (`dayflow/server/src/routes/*.ts`):

| Module | Base Path | Key Endpoints |
| :--- | :--- | :--- |
| **Health** | `/health` | `GET /health` |
| **Authentication** | `/api/auth` | `POST /register`, `POST /register/send-otp`, `POST /register/verify-otp`, `POST /login`, `POST /logout`, `POST /forgot-password`, `POST /reset-password`, `GET /me`, `PUT /change-password` |
| **Employees & Approvals** | `/api/employees` | `GET/PUT /profile/me`, `POST /profile/me/image`, `GET/POST /departments`, `GET /pending-approvals`, `POST /:id/approve-registration`, `POST /:id/reject-registration`, `GET/POST /`, `GET/PUT /:id`, `GET/POST /:id/documents`, `DELETE /:id/documents/:docId` |
| **Attendance** | `/api/attendance` | `POST /check-in`, `POST /break/start`, `POST /break/end`, `POST /check-out`, `GET /today`, `GET /month`, `GET /live-today`, `GET /live-status`, `GET /my`, `GET /weekly`, `GET /all`, `GET /employee/:id` |
| **Leave** | `/api/leave` | `POST /`, `POST /apply`, `GET /my`, `GET /`, `GET /all`, `PUT /:id/approve`, `PUT /:id/reject` |
| **Payroll** | `/api/payroll` | `GET /my`, `GET /my/salary-structure`, `GET /slip/:id`, `GET /all`, `GET /salary-structure/:employeeId`, `POST /salary-structure`, `POST /generate` |
| **Notifications & Analytics** | `/api/notifications`, `/api/analytics`, `/api/announcements` | `GET /api/notifications/`, `/unread-count`, `PUT /:id/read`, `PUT /read-all`; `GET /api/analytics/{dashboard,attendance,leave,payroll,reports/*}`; `GET/POST /api/announcements`, `DELETE /:id` |

### 🔄 End-to-End Operational Lifecycle Workflow:

```mermaid
flowchart LR
    Signup["1. Register + Brevo 6-Digit Email OTP"] --> Approve["2. HR/Admin Approval (`POST /approve-registration`)"]
    Approve --> Daily["3. Daily Check-In / Breaks / Leave Requests"]
    Daily --> Payroll["4. Generate Payroll & Export `jsPDF` Slip"]
```

### ⚡ Quickstart & Local Setup:

```bash
# 1. Clone and enter project workspace
git clone https://github.com/Tharun4743/odoohackathon.git
cd odoohackathon/dayflow

# 2. Configure dayflow/server/.env (see dayflow/server/.env.example)
# Include: PORT=5000, DATABASE_URL, JWT_SECRET, CLIENT_URL, BREVO_API_KEY, EMAIL_FROM,
# optional SMTP EMAIL_HOST/PORT/USER/PASSWORD, CLOUDINARY_CLOUD_NAME/API_KEY/API_SECRET

# 3. Install dependencies & seed schema
cd server && npm install
# Apply database schema and optional seed via scripts (migrate / seed)
npm run dev   # Express :5000

# 4. In a second terminal, install & start client
cd ../client && npm install
npm run dev   # Vite :5173

# Production Monorepo Build (triggered from dayflow/server/package.json):
# Compiles server TS, builds ../client, and copies ../client/dist into dayflow/server/public
cd ../server && npm run build && npm start
```

---

## 5. 📈 Quantifiable Impact & Measurable Benefits

- **End-to-End People Operations Coverage**: Consolidates onboarding approvals, department directories, daily attendance/break tracking, leave workflows, salary structures, announcements, and analytics into 1 unified API.
- **Zero Port-25 SMTP Failure Risk in Cloud Hosts**: Prioritizes Brevo's Port 443 HTTPS REST API for 2-step OTP and password reset dispatches, retaining SMTP strictly as an optional fallback.
- **Automated Audit & Document Centralization**: Stores employee identity/HR documents inside Cloudinary CDN linked cleanly to employee records in PostgreSQL.
- **Instant PDF Payslip Exports**: Eliminates manual formatting by generating itemized payslips directly in the browser via `jspdf` and `html2canvas`.

---

## 6. 🚀 Feasibility, Operational Viability & Scalability

- **Single-Container Render Deployment**: Setting Render Root Directory to `dayflow/server` runs `npm install && npm run build`, bundling the compiled React client directly inside Express static hosting (`server/public`).
- **Schema Governance Note**: [`dayflow/database/schema.sql`](dayflow/database/schema.sql) defines the 10 relational tables and enums (`user_role`, `attendance_status`, `leave_type`, `leave_status`, `notification_type`, `employee_status`); ensure runtime approval columns (`is_approved`, `approval_status`) are migrated cleanly when initializing fresh databases.
- **Strict Request Validation**: Validates client forms (`react-hook-form` + `zod`) alongside server payloads (`zod ^4.4.3`), CORS policies, and rate limiters.

---

## 7. 👨‍💻 Engineering Author

### 👥 Odoo Hackathon Team & Module Ownership:

| # | Team Member | Contact Identity | System Role | Primary Feature Domain |
| :-: | :--- | :--- | :--- | :--- |
| **1** | **Tharun Kumar K** | `tharunkumark42007@gmail.com` | `ADMIN` (Lead Architect) | Two-Level Brevo Auth, HR Approvals, Employee Lifecycle |
| **2** | **Sanjay S** | `sanjayselvakumar05@gmail.com` | `HR` (HR Operations Lead) | Attendance Payroll Ledger, PDF Slips & Financial Analytics |
| **3** | **Ramkishore S M** | `ramkishoresm@gmail.com` | `EMPLOYEE` (Systems Engineer) | Shift Tracking, Check-In/Break Flows & Attendance Views |
| **4** | **Santhoshkumar S** | `writetokumarsanthosh@gmail.com` | `EMPLOYEE` (Full Stack Lead) | Time-Off Scheduling, Leave Approvals & Balances |

<table border="0" itemscope itemtype="https://schema.org/Person">
  <tr>
    <td width="130" align="center" valign="middle">
      <img src="https://github.com/Tharun4743.png" width="105" style="border-radius: 6px;" alt="Tharunkumar K — Full Stack Developer & AI Systems Engineer at V.S.B. Engineering College" title="Tharunkumar K — V.S.B. Engineering College (VSBEC)" itemprop="image" />
    </td>
    <td>
      <h3 itemprop="name">Tharunkumar K</h3>
      <p>
        <b itemprop="jobTitle">Full-Stack Systems Engineer &amp; AI/ML Developer</b> | <b>V.S.B. Engineering College (VSBEC)</b><br/>
        🎓 <b>B.Tech in Information Technology</b> — <b>V.S.B. Engineering College, Karur</b> (Batch 2024–2028)<br/>
        💼 <b>Full-Stack Engineering Intern</b> — <b>Neura Global</b> (Certificate ID: <code>NG/SIP/2026/015</code>) · <b>Software Intern</b> — <b>Infosys Springboard</b><br/>
        🏆 <b>1st Place Winner</b> — <b>Code Thugs 2K26</b> | 🥉 <b>3rd Prize</b> — <b>Neural Minds AI/ML Hackathon</b><br/>
        🇮🇳 <b>National Finalist</b> — <b>Odoo × NMIT 2026 &amp; India Innovates 2026</b> | 🚀 <b>SIH 2025 &amp; 2026 Top 50 Nominee</b>
      </p>
      <p>
        🚀 <b>Flagship Engineering Systems:</b><br/>
        • ⚡ <b>GOAT Code Editor (GOAT-CE)</b> — Real-Time Collaborative Web IDE, WebRTC Voice Mesh &amp; AI &nbsp;<a href="https://github.com/Tharun4743/GOAT-CE"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://goatcode-editor.onrender.com"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        • 🏛️ <b>VSBEC IT Vault (TaskManager)</b> — Institutional Task Governance, Coding Sandbox &amp; LeetCode/GitHub Sync &nbsp;<a href="https://github.com/Tharun4743/taskmanager"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://taskmanagervsbec.vercel.app/"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        • 🔍 <b>FINDORA AI</b> — 6-Signal Campus Lost &amp; Found Intelligence Network &amp; Telegram Bot &nbsp;<a href="https://github.com/Tharun4743/findora-ai"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://findoravsbec.vercel.app"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        • 🧠 <b>TK-Vault (AURA)</b> — Sovereign Document Intelligence &amp; Air-Gapped Local RAG Engine &nbsp;<a href="https://github.com/Tharun4743/TK-Vault"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a><br/>
        • 🛡️ <b>SecureMailScope</b> — AI-Assisted Cryptographic Email Security Posture Engine &amp; MV3 Extension &nbsp;<a href="https://github.com/Tharun4743/SecureMailScope"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>
      </p>
      <p>
        <a href="https://tharunkumark4743.netlify.app/"><img src="https://img.shields.io/badge/Portfolio-0284c7?style=flat-square&logo=googlechrome&logoColor=white" alt="Portfolio" /></a>&nbsp;
        <a href="https://github.com/Tharun4743"><img src="https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub" /></a>&nbsp;
        <a href="https://www.linkedin.com/in/tharunkumark4743"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>&nbsp;
        <a href="https://leetcode.com/u/Tharunkumar__K/"><img src="https://img.shields.io/badge/LeetCode-FFA116?style=flat-square&logo=leetcode&logoColor=white" alt="LeetCode" /></a>&nbsp;
        <a href="mailto:tharunkumark42007@gmail.com"><img src="https://img.shields.io/badge/Email-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email" /></a>
      </p>
    </td>
  </tr>
</table>

---

## 8. 🔒 License

**Proprietary — Work Suite HRMS (Odoo Hackathon 2026)** *(No standalone open-source license file is distributed at repository root)*. Copyright © 2026 Work Suite HRMS Team.

<!-- =========================================================================
   SEO & RECRUITER METADATA
   Project: Work Suite HRMS (Dayflow)
   Canonical URL: https://github.com/Tharun4743/WorkSuite-HRMS
   Lead Architect: Tharunkumar K (Tharun4743)
========================================================================= -->
