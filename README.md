<div align="center">

# 🏢 Work Suite HRMS (Dayflow)

### *Enterprise Workforce Operations, Employee Management & Compliance Platform*

[![Live Demo](https://img.shields.io/badge/Live_Demo-worksuite--hrms-10B981?style=for-the-badge&logo=render&logoColor=white)](https://worksuite-hrms.onrender.com)
[![GitHub](https://img.shields.io/badge/GitHub-Tharun4743%2FWorkSuite--HRMS-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Tharun4743/WorkSuite-HRMS)
[![React](https://img.shields.io/badge/React-19.2-61DAFB?style=for-the-badge&logo=react&logoColor=black)](https://react.dev/)
[![Express](https://img.shields.io/badge/Express-5.2-339933?style=for-the-badge&logo=express&logoColor=white)](https://expressjs.com/)
[![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)](dayflow/database/schema.sql)
[![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](LICENSE.md)

</div>

---

## Visual Preview

<div align="center">
  <img src="dayflow/Screenshot%20(1507).png" alt="Work Suite HRMS Dashboard Preview" width="92%" style="border-radius: 10px;" />
</div>

---

## Existing Solutions & Critical Gaps

- **Fragmented HR Onboarding**: Employee registrations, department rosters, document uploads, and salary structures are often scattered across spreadsheets without structured approval queues.
- **Manual Attendance & Leave Reconciliation**: Calculating monthly billable days, break durations, and paid vs. unpaid leave deductions manually leads to recurring payroll mismatches.
- **Weak Identity & Role Segregation**: Allowing self-registered users immediate access without email verification or HR/Admin approval compromises payroll confidentiality.
- **Cloud SMTP Bottlenecks**: Standard SMTP ports frequently time out on hosted PaaS containers, breaking transactional onboarding and password-reset emails.

---

## Proposed Solution

**Work Suite HRMS (Dayflow)** is a full-stack TypeScript monorepo (`dayflow/client` + `dayflow/server` + `dayflow/database`) engineered for the **Odoo × NMIT Hackathon**. It unifies verified employee onboarding, role-based portals, live attendance and break tracking, leave approval workflows, automated payroll ledgers, and vector PDF payslip generation in a single deployable platform.

---

## Technical Approach & System Architecture

```mermaid
flowchart TD
    subgraph Client ["React 19 + Vite 8 + Tailwind CSS v4"]
        AuthUI["Login, Brevo OTP Signup & Password Reset"]
        EmpUI["Employee Workspace (Dashboard, Attendance, Leave, Payroll)"]
        HRUI["HR & Admin Portal (Employees, Analytics, Reports)"]
        ChartsPDF["Recharts Analytics & jsPDF Payslip Generator"]
    end

    subgraph Server ["Express 5.2 API & Static Host"]
        Security["JWT + bcryptjs + helmet + zod + express-rate-limit"]
        Routes["REST Modules (/auth, /employees, /attendance, /leave, /payroll, /notifications, /analytics, /announcements)"]
        Mailer["Brevo HTTPS v3 API + Nodemailer Fallback"]
        CDN["Cloudinary v2 + Multer Document Storage"]
    end

    subgraph Database ["PostgreSQL"]
        PG[("PostgreSQL Pool (pg)")]
    end

    AuthUI --> Security
    EmpUI --> Security
    HRUI --> Security
    EmpUI --> ChartsPDF
    Security --> Routes
    Routes --> PG
    Routes --> Mailer
    Routes --> CDN
```

---

## Key Features

- **Two-Stage Verified Onboarding**: Enforces 6-digit email OTP verification via Brevo HTTPS API (with Nodemailer fallback) followed by explicit HR/Admin registration approval, secured with JWT, `bcryptjs`, `helmet`, `zod`, and `express-rate-limit`.
- **Role-Based Portals (RBAC)**: Separates public auth routes, employee self-service workspaces (`/dashboard`, `/profile`, `/attendance`, `/leave`, `/payroll`, `/notifications`), and privileged HR/Admin views (`/employees`, `/analytics`, `/reports`).
- **Live Attendance & Break Accounting**: Supports daily check-in, break start/end, and check-out workflows alongside live roster status tracking.
- **Leave Approval & Announcements**: Streamlines leave requests with HR/Admin approve/reject workflows, organization-wide announcements, and notification polling.
- **Automated Payroll & Vector PDF Payslips**: Computes payroll ledgers from employee salary structures and generates downloadable vector PDF salary slips using `jspdf` and `html2canvas`.

---

## Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Frontend** | React 19, TypeScript, Vite 8, Tailwind CSS v4, React Router v7, Recharts, React Hook Form, Zod, Axios, jsPDF, html2canvas |
| **Backend** | Node.js, Express 5, TypeScript, JWT (`jsonwebtoken`), `bcryptjs`, Helmet, `express-rate-limit`, Multer, Nodemailer |
| **Database & Storage** | PostgreSQL (`pg`), Cloudinary |
| **Deployment** | Render Web Service (Express serving compiled Vite `dist/`) |

---

## Impact

- Eliminates manual spreadsheet reconciliation by connecting attendance, leave approvals, and salary structures directly to payroll generation.
- Enforces enterprise-grade access control and auditability from initial signup through monthly payslip distribution.

---

## Author & Links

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

## License

This project is licensed under the MIT License — see [LICENSE.md](LICENSE.md) for details.

<!--
SEO & Recruiter Metadata:
Project: WorkSuite-HRMS (Dayflow)
Author: Tharunkumar K (VSBEC, B.Tech IT 2024-2028)
Category: Full-Stack Enterprise HRMS, Workforce Operations, Payroll & Compliance
Stack: React 19, TypeScript, Vite 8, Tailwind CSS v4, Express 5, PostgreSQL, Cloudinary, Brevo API, jsPDF
Event: Odoo x NMIT Hackathon
-->
