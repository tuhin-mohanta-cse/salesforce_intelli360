# IntelliCare 360 – Salesforce Service Automation

## 1. Project Overview

IntelliCare 360 is a Salesforce Service Cloud-based customer complaint and support management solution designed for a fictional Non-Banking Financial Company (NBFC).

The system centralizes customer complaints, automates case assignment, monitors SLA milestones, and helps support teams resolve customer issues efficiently.

## 2. Business Problems

- Customer complaints arrive through multiple channels.
- Manual case assignment causes delays.
- SLA monitoring is difficult.
- Agents need quick access to support knowledge.
- Supervisors need visibility into complaint performance.

## 3. Technology Stack

- Salesforce Service Cloud
- Salesforce Lightning Experience
- Salesforce Flow Builder
- Salesforce Apex
- Salesforce Knowledge
- Salesforce Reports and Dashboards
- Visual Studio Code
- Salesforce CLI
- Git and GitHub

## 4. Case Management

Three Case Record Types:

1. Loan Support
2. Payment Support
3. Account Support

Case intake channels:

- Web-to-Case
- Email-to-Case
- Phone (agent-created Case)

Custom fields include Case Category, Sub Category, Severity, Customer Impact, Resolution Category, Resolution Summary, Repeat Complaint and Customer Reference.

## 5. Case Assignment and Routing

Assignment Rules route cases to:

- Loan Support Queue
- Payment Support Queue
- Account Support Queue
- General Support Queue

Omni-Channel is configured for support work routing.

## 6. SLA and Escalation

Entitlement Process: IntelliCare 360 SLA Process.

Configured milestones:

- First Response: 30 minutes
- Resolution: 480 minutes

Critical Cases use escalation automation.

## 7. Knowledge Management

15 published Knowledge articles support common customer enquiries, including loan applications, payment failures, refunds and complaint tracking.

Suggested articles are enabled on Cases.

## 8. Flow Automation

The project includes:

- Case acknowledgement email Flow.
- Follow-up Task creation Flow.

## 9. Apex Automation

Apex components:

- IntelliCareCaseTrigger
- IntelliCareCaseHandler
- IntelliCareCaseTriggerTest

Critical Cases are automatically assigned High Priority and marked escalated.

Test coverage achieved: 100% for the Handler and Trigger in the recorded test run.

Three tests passed, including a 200-record bulk test. Org-wide coverage in that run was 87%.

## 10. Reports and Dashboard

Dashboard: IntelliCare 360 Service Performance Dashboard.

Reports:

- IntelliCare 360 – Open Cases
- IntelliCare 360 – Escalated Cases
- IntelliCare 360 – FCR Report
- IntelliCare 360 – Average Case Resolution Time

Case Resolution Time is calculated from Case creation to closure and represents elapsed calendar time, not actual agent working time.

## 11. Security and Permissions

Two permission sets:

- IntelliCare 360 Agent
- IntelliCare 360 Supervisor

Agent and Supervisor access is configured according to their support responsibilities.

## 12. Conclusion

IntelliCare 360 demonstrates how Salesforce Service Cloud can centralize customer support, automate complaint handling, monitor SLAs, and provide operational visibility through reports and dashboards.


flowchart TD
    A[Customer] --> B{Complaint Channel}

    B --> C[Web-to-Case]
    B --> D[Email-to-Case]
    B --> E[Phone - Agent Created]

    C --> F[Salesforce Service Cloud]
    D --> F
    E --> F

    F --> G[Case Management]
    G --> H[Case Record Types]
    G --> I[Assignment Rules]
    I --> J[Support Queues]
    J --> K[Omni-Channel]

    G --> L[Entitlement and SLA]
    L --> M[Escalation Rules]

    G --> N[Record-Triggered Flows]
    N --> O[Acknowledgement Email]
    N --> P[Follow-up Task]

    G --> Q[Apex Trigger and Handler]
    G --> R[Knowledge Articles]

    G --> S[Reports and Dashboard]
    S --> T[Agent and Supervisor Monitoring]

 ## Day 19 – Final Verification

### 1. Omni-Channel Routing
- Agent presence status: Available – Case Support.
- IntelliCare Agent added to all four support queues.
- General Inquiry test Case successfully assigned to General Support Queue.
- Omni-Channel successfully pushed a Case to the available agent.

### 2. SLA Verification
- First Response to Customer milestone visible.
- Resolution Time milestone visible.
- Resolution SLA confirmed working.

### 3. Automated Email Flow
- Created a test Case using a valid customer email address.
- Automatic acknowledgement email successfully received.
- Email subject: IntelliCare 360 - Complaint Received.

### 4. Apex Testing
- IntelliCareCaseTriggerTest executed successfully.
- Three test methods passed.
- Zero test failures.
- Trigger and handler coverage: 100%.
- Org-wide code coverage: 87%.
- Bulk test verified processing of 200 Cases.

### 5. Dashboard
- Open Cases component.
- Escalated Cases component.
- First Contact Resolution chart.
- Average Case Resolution Time chart.

### 6. Final Notes
The IntelliCare 360 project includes Case management, automated routing, Omni-Channel, SLA milestones, Knowledge articles, Flow automation, Apex business rules, permission sets, and performance dashboards.

Functional verification was performed in the Salesforce Developer Org. Individual test results should be retained as supporting screenshots.