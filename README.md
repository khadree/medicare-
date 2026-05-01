# MediCare+ Infrastructure Management

This repository contains the Infrastructure as Code (IaC) for the MediCare+ Healthcare Management System. Built with a **Modular Monolith** approach on AWS, it balances the need for high reliability (99.5% uptime) with the operational capacity of an 8-person engineering team.

## 🏗 Architecture Overview

The system is deployed across multiple Availability Zones (AZs) to ensure high availability and HIPAA-compliant data durability.

*   **Compute:** AWS Fargate (Serverless Containers) for quarterly, low-risk deployments.
*   **Database:** Amazon Aurora PostgreSQL for ACID-compliant medical records and appointments.
*   **Real-Time:** AWS AppSync (WebSockets) for emergency telemedicine signaling.
*   **Integration:** AWS PrivateLink for secure, non-internet-facing connections to hospital HL7/FHIR systems.
*   

## **System Diagram / Architecture Diagram**

See the implementation/ folder for detailed communication flows, interaction justifications and Overview. 

## 📂 Project Structure

```


├── main.tf                 # Root module orchestration
├── variables.tf            # Global variables (Region, Environment, etc.)
├── outputs.tf              # Critical infrastructure endpoints
├── environments
|   ├── dev.tfvars
|   ├── stagging.tfvars
├── modules/
│   ├── vpc/                # Networking, NAT, and PrivateLink SGs
│   ├── appsync/            # Real-time GraphQL API & Resolvers
│   ├── backup/             # Centralized AWS Backup policies
│   ├── kms/                # Encryption key management (At-rest/In-transit)
│   ├── privatelink/        # Secure hospital system integration
│   ├── s3/                 # Encrypted storage for medical imaging
|   ├── ecs/  
|   ├── rds
|   ├── alb
|   └── lambda/  
```

## 🔐 Security & Compliance

*   **Encryption:** All data is encrypted at rest using AWS KMS keys.
*   **Networking:** Databases and Application Servers are located in **Private Subnets**.
*   **Auditability:** Every infrastructure change is version-controlled and applied via Terraform.
*   **Isolation:** The `privatelink` module ensures patient data never traverses the public internet when syncing with hospitals.

## 🚀 Getting Started

### Prerequisites
*   Terraform v1.5+
*   AWS CLI configured with appropriate permissions.
*   An existing S3 bucket for the Terraform Backend (State Lock).

### Initialization
```bash
terraform init
```

### Validation & Planning
```bash
# Verify syntax and references
terraform validate

# Review changes before applying
terraform plan -out=tfplan
```

### Deployment
Updates are deployed **quarterly** as per company policy.
```bash
terraform apply "tfplan"
```

## 🛠 Disaster Recovery
We maintain a **99.5% uptime** SLA. 
*   **Backups:** Managed via the `backup` module with a 30-day retention policy.
*   **Failover:** Aurora PostgreSQL is configured for Multi-AZ automatic failover.
*   **Recovery:** In the event of a regional failure, cross-region snapshots can be restored via the `backup_vault`.

---

**Author**: Kadiri George 
**Version**: 1.0.0  
**Last Updated**: April 2026
