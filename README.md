# AI Campaign Audience Builder & Decisioning Platform

> **An end-to-end data engineering, analytics, and agentic AI platform
> for intelligent customer campaign targeting and decisioning.**

## 1. Project Overview

The **AI Campaign Audience Builder & Decisioning Platform** is a
portfolio-grade project that combines:

-   **SQL & Data Engineering** --- build reusable customer, product,
    transaction, engagement, and campaign logic for audience selection.
-   **Power BI** --- measure campaign performance, audience quality,
    conversion, engagement, revenue, and ROI.
-   **Agentic AI** --- translate a natural-language campaign brief into
    explainable targeting logic, validate the logic against available
    data, and produce an audience definition.
-   **GitHub-first engineering practices** --- clean SQL, documented
    business rules, reproducible workflows, tests, sample outputs, and
    clear project documentation.

The platform is designed around a realistic marketing/customer-data
environment containing **21 relational tables**. The database provides
the foundation for customer segmentation, eligibility rules, campaign
targeting, suppression logic, campaign measurement, and decisioning.

The core idea is:

> **Campaign description → AI interprets intent → SQL targeting logic is
> generated/validated → eligible audience is produced → campaign is
> executed → performance is measured → insights feed future
> decisioning.**

------------------------------------------------------------------------

## 2. Business Problem

Marketing teams often know **what audience they want**, but translating
a campaign brief into accurate, reproducible data logic can be slow and
inconsistent.

For example:

> "Target existing customers who are highly engaged, have recently
> interacted with us, are likely to be interested in a new premium
> product, and exclude customers who were contacted recently or are
> otherwise ineligible."

This seemingly simple request may require:

-   Customer profile data
-   Demographics
-   Segments
-   Product relationships
-   Transaction history
-   Balances or account information
-   Digital engagement
-   Campaign history
-   Contactability
-   Eligibility rules
-   Suppression rules
-   Recency/frequency/value calculations
-   Business-specific exclusions

This project turns that process into a **repeatable decisioning
platform**.

------------------------------------------------------------------------

## 3. Objectives

### Primary Objectives

1.  Build a robust relational marketing/customer data foundation.
2.  Create reusable SQL logic for customer segmentation and campaign
    targeting.
3.  Design a standardized **Campaign Audience Decision Framework**.
4.  Build an Agentic AI workflow that interprets campaign descriptions.
5.  Generate transparent, auditable targeting rules rather than
    black-box audience selections.
6.  Create Power BI dashboards to evaluate campaign performance.
7.  Demonstrate a complete **target → execute → measure → learn**
    lifecycle.
8.  Maintain production-style documentation and code organization
    suitable for GitHub.

### Portfolio Objective

The project should demonstrate practical capability across:

**Data Engineering + SQL + Analytics + BI + AI/LLM + Business
Decisioning**

rather than presenting these technologies as isolated components.

------------------------------------------------------------------------

## 4. High-Level Architecture

``` text
                    ┌─────────────────────────┐
                    │      Campaign Brief     │
                    │  Natural Language Input │
                    └────────────┬────────────┘
                                 │
                                 ▼
                    ┌─────────────────────────┐
                    │      Agentic AI Layer   │
                    │                         │
                    │ • Intent extraction     │
                    │ • Audience requirements │
                    │ • Eligibility rules     │
                    │ • Suppression rules     │
                    │ • SQL planning          │
                    │ • Validation            │
                    └────────────┬────────────┘
                                 │
                                 ▼
                    ┌─────────────────────────┐
                    │     Decision Layer      │
                    │                         │
                    │ • Target criteria       │
                    │ • Segment logic         │
                    │ • Scoring               │
                    │ • Prioritisation        │
                    │ • Exclusions            │
                    └────────────┬────────────┘
                                 │
                                 ▼
┌──────────────────────────────────────────────────────────────┐
│                       SQL / Data Layer                        │
│                                                              │
│ Customer | Accounts | Products | Transactions | Engagement   │
│ Campaigns | Segments | Contactability | Other source tables │
└──────────────────────────────┬───────────────────────────────┘
                               │
                               ▼
                    ┌─────────────────────────┐
                    │    Audience Output      │
                    │                         │
                    │ • Eligible customers   │
                    │ • Segment              │
                    │ • Score                 │
                    │ • Reason / rule match   │
                    │ • Suppression status    │
                    └────────────┬────────────┘
                                 │
                                 ▼
                    ┌─────────────────────────┐
                    │     Campaign Layer      │
                    │                         │
                    │ Email / SMS / DM / etc. │
                    └────────────┬────────────┘
                                 │
                                 ▼
                    ┌─────────────────────────┐
                    │      Power BI Layer     │
                    │                         │
                    │ Reach | Conversion      │
                    │ Revenue | Engagement    │
                    │ ROI | Segment Results   │
                    └────────────┬────────────┘
                                 │
                                 ▼
                    ┌─────────────────────────┐
                    │     Learning Loop       │
                    │                         │
                    │ Performance → Insights  │
                    │ → Better future rules  │
                    └─────────────────────────┘
```

------------------------------------------------------------------------

## 5. Core Components

### 5.1 Data Foundation

The project uses a relational database containing **21 interconnected
tables** representing the customer and marketing ecosystem.

The database is used to demonstrate:

-   Relational modelling
-   Primary/foreign-key relationships
-   Data quality checks
-   Customer-level joins
-   Transaction aggregation
-   Behavioural features
-   Campaign history
-   Segmentation
-   Audience eligibility

The database schema and table creation scripts will be maintained under:

``` text
sql/schema/
```

Seed/sample data and loading scripts will be maintained separately.

------------------------------------------------------------------------

### 5.2 SQL Audience Decisioning

SQL is the core execution layer for customer targeting.

The project will build reusable logic for:

#### Customer Segmentation

Examples:

-   Customer lifecycle stage
-   Customer value
-   Product ownership
-   Engagement level
-   Transaction behaviour
-   Segment membership
-   Recency/Frequency/Monetary characteristics

#### Campaign Eligibility

Examples:

``` text
Customer is active
AND customer meets product criteria
AND customer is contactable
AND customer has sufficient engagement
```

#### Suppression Logic

Examples:

``` text
EXCLUDE recently contacted customers
EXCLUDE customers who already converted
EXCLUDE customers who are ineligible
EXCLUDE customers who opted out
EXCLUDE conflicting campaign audiences
```

#### Prioritisation

Eligible customers can be ranked using:

-   Customer value
-   Engagement
-   Recency
-   Propensity-style scores
-   Campaign fit
-   Relationship depth
-   Product affinity

The SQL should be designed as **modular, readable, testable business
logic**, not as one large query.

------------------------------------------------------------------------

## 6. Campaign Audience Decision Framework

Every campaign should follow a consistent structure.

### Step 1 --- Campaign Intent

What is the campaign trying to achieve?

Examples:

-   Product acquisition
-   Cross-sell
-   Upsell
-   Retention
-   Reactivation
-   Engagement
-   Education
-   Customer loyalty

### Step 2 --- Target Audience

Who should receive the campaign?

Define:

-   Customer characteristics
-   Product relationships
-   Behavioural requirements
-   Value thresholds
-   Engagement requirements

### Step 3 --- Eligibility

Who is allowed to receive the campaign?

### Step 4 --- Suppression

Who must be excluded?

### Step 5 --- Prioritisation

If the audience is larger than the campaign capacity, who should be
contacted first?

### Step 6 --- Measurement

How will success be evaluated?

Example metrics:

-   Audience size
-   Reach
-   Conversion rate
-   Response rate
-   Revenue
-   Average revenue per customer
-   Incremental value
-   Cost
-   ROI
-   Segment performance

------------------------------------------------------------------------

## 7. Agentic AI Layer

The AI component is intended to move beyond simple text generation.

The agent should reason through a campaign request and produce a
structured campaign specification.

### Example Input

``` text
"Create a campaign for customers who may be interested in a premium
product. Focus on engaged existing customers with strong recent activity,
but avoid anyone contacted in the last 30 days."
```

### Expected AI Output

``` text
Campaign Objective:
Premium Product Acquisition

Target:
- Existing customers
- High recent engagement
- Relevant product/customer characteristics
- Recent activity

Suppression:
- Contacted within 30 days
- Already owns target product
- Ineligible customers
- Uncontactable customers

Prioritisation:
- Higher customer value
- Higher engagement
- Stronger product affinity
```

The agent should then map these requirements to the available database
fields and produce a proposed SQL strategy.

------------------------------------------------------------------------

## 8. Agent Workflow

The intended agentic workflow is:

``` text
Campaign Brief
      ↓
Intent Extraction
      ↓
Requirement Decomposition
      ↓
Schema / Metadata Retrieval
      ↓
Business Rule Mapping
      ↓
Targeting Logic Generation
      ↓
SQL Generation
      ↓
SQL Validation
      ↓
Audience Quality Checks
      ↓
Audience Output
      ↓
Explanation / Audit Log
```

### Important Design Principle

The AI should **not silently decide who gets targeted**.

Every audience should have an explainable decision trail:

``` text
Customer
   ↓
Matched target rule
   ↓
Passed eligibility
   ↓
Passed suppression
   ↓
Assigned score / priority
   ↓
Included in campaign
```

------------------------------------------------------------------------

## 9. Power BI Analytics Layer

Power BI will be used to turn campaign execution data into actionable
insights.

### Dashboard 1 --- Campaign Executive Overview

KPIs:

-   Total campaigns
-   Customers targeted
-   Customers reached
-   Responses
-   Conversions
-   Conversion rate
-   Revenue
-   Campaign cost
-   ROI

### Dashboard 2 --- Audience Performance

Analyse performance by:

-   Customer segment
-   Customer value
-   Product
-   Channel
-   Geography
-   Engagement level
-   Campaign type

### Dashboard 3 --- Campaign Funnel

``` text
Eligible Audience
        ↓
Targeted
        ↓
Reached
        ↓
Engaged
        ↓
Converted
        ↓
Revenue
```

### Dashboard 4 --- Decisioning Quality

Measure:

-   Inclusion rate
-   Suppression rate
-   Rule match rates
-   Audience overlap
-   Audience size by rule
-   Conversion by decision score
-   AI-generated vs manually defined audiences

### Dashboard 5 --- Campaign Comparison

Compare:

-   Campaigns
-   Segments
-   Channels
-   Targeting strategies
-   AI-generated logic versions

------------------------------------------------------------------------

## 10. Key Metrics

### Audience Metrics

-   Eligible Customers
-   Targeted Customers
-   Suppressed Customers
-   Reach Rate
-   Audience Growth
-   Audience Overlap

### Engagement Metrics

-   Open Rate
-   Click Rate
-   Response Rate
-   Engagement Rate

### Conversion Metrics

-   Conversion Rate
-   Product Conversion Rate
-   Customer Conversion Rate

### Financial Metrics

-   Revenue
-   Average Revenue per Customer
-   Campaign Cost
-   Cost per Conversion
-   ROI

### Decisioning Metrics

-   Rule Match Rate
-   Suppression Rate
-   Audience Precision
-   Audience Conversion
-   Score-to-Conversion relationship

------------------------------------------------------------------------

## 11. Repository Structure

The repository will follow a clean GitHub-first structure.

``` text
ai-campaign-audience-builder/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── docs/
│   ├── architecture/
│   ├── data_dictionary/
│   ├── business_rules/
│   ├── campaign_playbooks/
│   ├── decisioning_framework/
│   └── project_notes/
│
├── sql/
│   ├── schema/
│   ├── seed_data/
│   ├── data_quality/
│   ├── transformations/
│   ├── features/
│   ├── segmentation/
│   ├── targeting/
│   ├── suppression/
│   ├── scoring/
│   ├── campaigns/
│   └── analytics/
│
├── ai/
│   ├── agents/
│   ├── prompts/
│   ├── tools/
│   ├── schema_mapping/
│   ├── sql_generation/
│   ├── validation/
│   └── evaluation/
│
├── powerbi/
│   ├── dashboards/
│   ├── data_model/
│   ├── measures/
│   └── documentation/
│
├── data/
│   ├── sample/
│   └── data_dictionary/
│
├── tests/
│   ├── sql/
│   ├── targeting/
│   ├── data_quality/
│   └── ai/
│
├── notebooks/
│   ├── exploration/
│   ├── feature_engineering/
│   └── experiments/
│
└── outputs/
    ├── audiences/
    ├── campaign_results/
    └── reports/
```

------------------------------------------------------------------------

## 12. Engineering Principles

This project will follow these principles throughout development.

### Reproducibility

Every important result should be reproducible from the repository.

### Modularity

Business rules should be separated into reusable components.

### Explainability

Every targeting decision should be explainable.

### Data Quality

Audience logic should include validation and sanity checks.

### Version Control

Changes to targeting logic should be tracked through Git.

### Separation of Concerns

Keep:

``` text
Data
→ Transformation
→ Features
→ Decision Logic
→ AI
→ Campaign Output
→ Analytics
```

separate.

### Business + Technical Documentation

Every major piece of logic should explain:

1.  What it does
2.  Why it exists
3.  Which data it uses
4.  How it works
5.  What assumptions it makes
6.  How it should be validated

------------------------------------------------------------------------

## 13. Example Campaign Use Cases

The platform will eventually support multiple campaign scenarios.

### Use Case 1 --- Cross-Sell

Target customers who have one product but may be suitable for a
complementary product.

### Use Case 2 --- Upsell

Identify high-value customers who may be suitable for a premium
offering.

### Use Case 3 --- Retention

Identify customers showing behavioural signals associated with reduced
engagement.

### Use Case 4 --- Reactivation

Find previously active customers whose recent engagement has declined.

### Use Case 5 --- Engagement

Target customers based on recent digital or transactional activity.

### Use Case 6 --- High-Value Customer Campaign

Prioritise customers using customer value and behavioural
characteristics.

### Use Case 7 --- AI-Generated Campaign

Provide only a natural-language campaign description and allow the agent
to generate a proposed audience strategy.

------------------------------------------------------------------------

## 14. Example End-to-End Scenario

### Campaign Brief

``` text
"Target valuable existing customers who are highly engaged and may be
interested in a complementary product. Do not target customers who already
have the product or who have been contacted recently."
```

### Platform Flow

``` text
1. AI reads campaign description
          ↓
2. Extracts objective and constraints
          ↓
3. Identifies required customer attributes
          ↓
4. Maps requirements to database schema
          ↓
5. Generates targeting logic
          ↓
6. Generates SQL
          ↓
7. Runs validation checks
          ↓
8. Produces eligible audience
          ↓
9. Assigns targeting explanation / score
          ↓
10. Campaign is measured in Power BI
          ↓
11. Results are analysed
          ↓
12. Insights improve future campaign logic
```

------------------------------------------------------------------------

## 15. Data Quality & Validation

Before an audience is released, the platform should validate:

### Data Checks

-   Missing customer identifiers
-   Duplicate customers
-   Invalid relationships
-   Missing required attributes
-   Invalid dates
-   Invalid transaction values

### Audience Checks

-   Audience size
-   Duplicate audience records
-   Null critical fields
-   Suppression compliance
-   Eligibility compliance
-   Product ownership exclusions
-   Contactability

### Business Checks

-   Unexpected audience growth
-   Unexpected audience reduction
-   Segment distribution
-   Campaign overlap
-   Historical comparison

A campaign should fail validation when critical rules are violated.

------------------------------------------------------------------------

## 16. AI Safety & Governance

Because the platform influences customer targeting, AI-generated logic
should be treated as **decision support**, not unrestricted autonomous
decision-making.

The project will therefore include:

-   Human review of generated campaign logic
-   SQL validation
-   Rule-level explanations
-   Audit logs
-   Version-controlled prompts
-   Version-controlled targeting rules
-   Reproducible audience generation
-   Clear separation between generated suggestions and approved
    production logic

The intended workflow is:

``` text
AI proposes
     ↓
System validates
     ↓
Human reviews
     ↓
Approved logic executes
```

------------------------------------------------------------------------

## 17. Success Criteria

The project will be considered successful when it can demonstrate the
following:

### SQL

-   Build the complete database schema.
-   Generate reliable customer-level features.
-   Create reusable targeting rules.
-   Implement eligibility and suppression logic.
-   Produce campaign-ready audiences.

### Power BI

-   Connect campaign/audience outputs to a semantic model.
-   Provide executive and operational campaign dashboards.
-   Measure campaign performance.
-   Compare audiences and targeting strategies.

### Agentic AI

-   Accept natural-language campaign descriptions.
-   Extract campaign requirements.
-   Map requirements to database fields.
-   Generate proposed targeting logic.
-   Generate SQL.
-   Validate generated SQL.
-   Explain the resulting audience.

### Engineering

-   Clean GitHub repository.
-   Reproducible SQL.
-   Documented business rules.
-   Tests and validation.
-   Version-controlled AI prompts.
-   Clear architecture documentation.

------------------------------------------------------------------------

## 18. Future Enhancements

Potential future extensions include:

-   Propensity modelling
-   Customer lifetime value
-   Next-best-action recommendations
-   Campaign optimisation
-   A/B testing
-   Uplift modelling
-   Audience similarity analysis
-   Campaign fatigue modelling
-   Multi-channel optimisation
-   Automated campaign performance summaries
-   Agent-based campaign planning
-   Human-in-the-loop approval workflows
-   Automated Power BI refresh and reporting
-   Production deployment architecture

------------------------------------------------------------------------

## 19. Project Roadmap

### Phase 1 --- Data Foundation

-   [ ] Finalise 21-table schema
-   [ ] Create database
-   [ ] Load dummy/sample data
-   [ ] Document relationships
-   [ ] Build data-quality checks

### Phase 2 --- Customer Intelligence

-   [ ] Create customer-level features
-   [ ] Build segmentation logic
-   [ ] Create behavioural metrics
-   [ ] Build customer scoring framework

### Phase 3 --- Campaign Decisioning

-   [ ] Define targeting framework
-   [ ] Build eligibility rules
-   [ ] Build suppression rules
-   [ ] Build prioritisation logic
-   [ ] Create reusable SQL audience templates

### Phase 4 --- Agentic AI

-   [ ] Define campaign specification schema
-   [ ] Build campaign-intent extraction
-   [ ] Build schema-mapping agent
-   [ ] Build SQL-generation agent
-   [ ] Build SQL-validation agent
-   [ ] Build audience-explanation layer

### Phase 5 --- Power BI

-   [ ] Build campaign data model
-   [ ] Create KPI measures
-   [ ] Build executive dashboard
-   [ ] Build audience dashboard
-   [ ] Build campaign-performance dashboard
-   [ ] Build decisioning-quality dashboard

### Phase 6 --- Testing & Documentation

-   [ ] Add SQL tests
-   [ ] Add audience validation tests
-   [ ] Evaluate AI-generated SQL
-   [ ] Document campaign examples
-   [ ] Document architecture
-   [ ] Prepare GitHub portfolio presentation

------------------------------------------------------------------------

## 20. Final Deliverable

The final project should demonstrate a complete, realistic marketing
decisioning workflow:

``` text
             HUMAN
               │
               │ Campaign Description
               ▼
        ┌───────────────┐
        │   AGENTIC AI  │
        └───────┬───────┘
                │
        Campaign Specification
                │
                ▼
        ┌───────────────┐
        │ SQL DECISION  │
        │     ENGINE    │
        └───────┬───────┘
                │
         Target Audience
                │
                ▼
        ┌───────────────┐
        │   CAMPAIGN    │
        └───────┬───────┘
                │
          Performance Data
                │
                ▼
        ┌───────────────┐
        │    POWER BI   │
        └───────┬───────┘
                │
             Insights
                │
                └──────────────► Better Decisions
```

### The final goal

**Build a portfolio project that shows how SQL, BI, data engineering,
and Agentic AI can work together to transform a natural-language
marketing objective into a measurable, explainable, and repeatable
customer audience decision.**

------------------------------------------------------------------------

## 21. Status

**Project Status:** `🚧 In Development`

This repository is being developed incrementally. The documentation,
SQL, AI workflows, dashboards, experiments, and campaign examples will
be updated as the platform evolves.
