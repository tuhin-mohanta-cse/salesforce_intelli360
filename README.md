# IntelliCare 360 – Salesforce Service Automation

## Project Overview
IntelliCare 360 is a Salesforce Service Cloud project designed for a fictional Patna-based Non-Banking Financial Company (NBFC). It automates customer complaint management, case routing, SLA monitoring and support operations.

## Business Problem
Customer complaints arrive through email, phone and web channels without consistent routing, resulting in delayed responses and poor visibility into support performance.

## Key Features

- **Case Management:** Three record types – Loan Support, Payment Support and Account Support.
- **Web-to-Case:** Customer complaint submission through a React/Vite form.
- **Email-to-Case:** Email-based case creation.
- **Assignment Rules:** Automated case assignment configuration.
- **Queues:** Dedicated support queues for different complaint categories.
- **Omni-Channel:** Agent presence and case routing configuration.
- **SLA Management:** First Response and Resolution milestones.
- **Escalation Rules:** Critical case escalation.
- **Knowledge Management:** 15+ published Knowledge Articles.
- **Flow Automation:** Customer acknowledgement and follow-up task automation.
- **Apex Development:** Custom trigger and handler for critical cases.
- **Bulk Testing:** Test class includes a 200-record bulk test.
- **Reports and Dashboard:** Open Cases, Escalated Cases, First Contact Resolution and Average Case Resolution Time.
- **Security:** Agent and Supervisor Permission Sets.

## Technology Stack

- Salesforce Service Cloud
- Apex Programming
- Salesforce Flow
- Lightning Knowledge
- SOQL
- React and Vite
- Salesforce CLI
- Git and GitHub

## Apex Testing Results

- Test methods: 3
- Passed: 3
- Failed: 0
- Trigger coverage: 100%
- Handler coverage: 100%
- Org-wide coverage: 87%
- Bulk test: 200 records

## Project Structure

```text
IntelliCare360/
├── force-app/
│   └── main/default/
│       ├── classes/
│       ├── triggers/
│       ├── objects/
│       ├── flows/
│       └── ...
├── docs/
│   ├── IntelliCare360_Project_Documentation.md
│   └── screenshots/
├── scripts/
├── README.md
└── sfdx-project.json
```

## Project Documentation

Detailed project documentation and implementation evidence are available in the `docs` folder.

## GitHub Repository

https://github.com/tuhin-mohanta-cse/salesforce_intelli360

## Project Objective

To demonstrate practical Salesforce Service Cloud skills through customer service automation, Apex development, SLA configuration, reporting and role-based access management.




# Salesforce DX Project

Salesforce DX is a development approach that brings source-driven development, team collaboration, and continuous integration to the Salesforce Platform. Instead of working directly in an org through a web browser, you work with metadata as source files in a local DX project, track changes in version control, and deploy through automated processes.

This project template gets you started with the tools and structure you need to build Salesforce applications using source control, scratch orgs, and the Salesforce CLI.

## Prerequisites

Before you start, make sure you have:

- **Salesforce CLI** - Download from [developer.salesforce.com/tools/salesforcecli](https://developer.salesforce.com/tools/salesforcecli). See [Install Salesforce CLI](https://developer.salesforce.com/docs/atlas.en-us.sfdx_setup.meta/sfdx_setup/sfdx_setup_install_cli.htm) for details.
- **VS Code with Salesforce Extension Pack** - See [Installation Instructions](https://developer.salesforce.com/docs/platform/sfvscode-extensions/guide/install.html) for details. Includes the Agentforce Vibes extension.
- **A development org** - Sign up for a free Developer Edition org [here](https://developer.salesforce.com/signup).
- **Dev Hub enabled** (optional, required to create scratch orgs) - You can enable Dev Hub in your development org under Setup > Dev Hub.  See [Provide Developers Access to Salesforce DX Tools](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/sfdx_setup_dx_tools.htm).

## Project Structure

Your DX project follows this structure:

- **`force-app/main/default/`** - Your metadata source files live in this default package directory. You can configure additional package directories in the `sfdx-project.json` file.
- **`config/`** - Scratch org definitions and project settings
- **`scripts/`** - Automation scripts for common tasks
- **`sfdx-project.json`** - Project manifest that defines package directories, namespace, API version, and other project-level settings

See [Salesforce DX Project Configuration](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/sfdx_dev_ws_config.htm).

## Get Started

Ready to start developing? The [Get Started with Salesforce DX](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/sfdx_dev_get_started_dx.htm) guide walks you through your first project, from creating a scratch org to creating a simple Apex class or LWC to deploying your code to a sandbox.

## Common Salesforce CLI Commands

Here are common CLI commands that you'll use the most:

- `sf org login web`: Authorize an org
- `sf org open`: Open your org in a browser
- `sf org create scratch`: Create a scratch org
- `sf project deploy start`: Deploy metadata to your org
- `sf project retrieve start`: Retrieve metadata from your org
- `sf template generate <artifact>`: Scaffold new components, such as Apex classes and triggers, LWC components, Lightning apps, and more
- `sf apex <command>`: Run Apex tests, run anonymous Apex blocks, and view logs
- `sf data <command>`: Work with test data
- `sf alias <command>`: Manage org aliases
- `sf config <command>`: Configure CLI settings

## Use Agentforce Vibes to Build Lightning Apps

Transform your ideas into custom Lightning apps that extend CRM workflows directly in Lightning Experience. Through natural conversations with Agentforce Vibes, implement custom objects and fields, complex business logic, and dynamic UI components. See [Build a Lightning App Using Agentforce Vibes](https://developer.salesforce.com/docs/platform/einstein-for-devs/guide/lexapp-overview.html).

## Additional Resources

- [Agentforce Vibes Developer Guide](https://developer.salesforce.com/docs/platform/einstein-for-devs/guide/einstein-overview.html)
- [Salesforce CLI Installation Guide](https://developer.salesforce.com/docs/atlas.en-us.sfdx_setup.meta/sfdx_setup/sfdx_setup_intro.htm)
- [Salesforce DX Developer Guide](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/)
- [Salesforce CLI Command Reference](https://developer.salesforce.com/docs/atlas.en-us.sfdx_cli_reference.meta/sfdx_cli_reference/)
- [Salesforce CLI Plugin Development Guide](https://developer.salesforce.com/docs/platform/salesforce-cli-plugin/guide/conceptual-overview.html)
- [Salesforce VS Code Extensions Documentation](https://developer.salesforce.com/tools/vscode/)

# IntelliCare 360 – Salesforce Service Automation

IntelliCare 360 is a Salesforce Service Cloud automation project developed for a fictional Non-Banking Financial Company (NBFC) based in Patna. The main objective of this project is to improve customer support operations by automating complaint management, case assignment, service-level monitoring and support team activities.

The business problem addressed by this project is that customer complaints arrive through different channels, including email, phone and web, without a consistent routing and tracking process. This can lead to delayed responses, poor case ownership and difficulty monitoring service performance.

To address these challenges, I implemented Salesforce Case Management with three record types: Loan Support, Payment Support and Account Support. Custom Case fields were created to capture complaint categories, severity, customer impact and resolution information. Web-to-Case was integrated with a React/Vite-based customer complaint form, and Email-to-Case was configured for email-based complaint registration. Phone complaints can also be registered manually by support agents.

The project includes dedicated support queues, Case Assignment Rules and Omni-Channel routing configurations to organize and distribute customer support work. Entitlement Management was configured with First Response and Resolution SLA milestones, along with escalation rules for critical cases.

A Knowledge Base containing more than 15 published articles was developed, and suggested articles were enabled on Case records to help agents find relevant solutions. Salesforce Flow was used to automate customer acknowledgement and follow-up task creation.

For custom business logic, I developed an Apex Trigger and Handler that automatically sets the Priority to High and marks a Case as escalated when its severity is Critical. A dedicated Apex test class covers critical cases, non-critical cases and bulk processing of 200 records. The recorded test execution passed all three tests, achieving 100% coverage for the trigger and handler and 87% org-wide coverage.

Finally, I created reports and a Service Performance Dashboard to monitor open cases, escalated cases, first-contact resolution and average case resolution time. Agent and Supervisor permission sets were also configured to demonstrate role-based access.

This project demonstrates my practical understanding of Salesforce Service Cloud, Apex programming, Flow automation, Knowledge Management, SLA configuration, testing, reporting and Git-based project development.