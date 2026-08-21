# Data Dictionary — `marketing_db`

Source: `sql/schema/` (`01_create_database.sql`, `02_create_table.sql`).

---

## 1. `segment`

**Purpose:** Customer segment lookup (3-letter codes).

| | |
|---|---|
| **Primary key** | `segment_id` |
| **Foreign keys** | None |
| **Important columns** | `segment_name`, `segment_description`, `created_date` |
| **Relationships** | Referenced by `customer.segment_id` |

---

## 2. `customer`

**Purpose:** Core customer / party record.

| | |
|---|---|
| **Primary key** | `cgid` |
| **Foreign keys** | `segment_id` → `segment(segment_id)` |
| **Important columns** | `first_name`, `last_name`, `organisation_name`, `date_of_birth`, `contact_no`, `foreign_applicant`, `nab_staff`, `created_date` |
| **Relationships** | Belongs to one `segment`. Referenced by `customer_address`, `customer_product`, `campaign_audience`, `communication_delivery`, `interaction`, `response`, `consent`, `preference`, `transaction`, `experiment_assignment`, `marketing_event` |

---

## 3. `customer_address`

**Purpose:** Customer addresses with type and effective dates.

| | |
|---|---|
| **Primary key** | `customer_address_id` |
| **Foreign keys** | `cgid` → `customer(cgid)` |
| **Important columns** | `address_type` (`HOME`/`MAILING`/`OTHER`), `address_line_1`, `address_line_2`, `suburb`, `state`, `postcode`, `country`, `is_primary`, `effective_from`, `effective_to`, `created_date` |
| **Relationships** | Many addresses per `customer` |

---

## 4. `product`

**Purpose:** Product catalog.

| | |
|---|---|
| **Primary key** | `product_id` |
| **Foreign keys** | None |
| **Important columns** | `product_code` (unique), `product_name`, `product_category`, `product_type`, `product_description`, `active_flag`, `created_date` |
| **Relationships** | Referenced by `customer_product`, `campaign_product`, `transaction_product` |

---

## 5. `customer_product`

**Purpose:** Customer holdings / accounts for products.

| | |
|---|---|
| **Primary key** | `customer_product_id` |
| **Foreign keys** | `cgid` → `customer(cgid)`; `product_id` → `product(product_id)` |
| **Important columns** | `account_reference` (unique), `status` (`ACTIVE`/`CLOSED`/`SUSPENDED`), `start_date`, `end_date`, `created_date` |
| **Relationships** | Links `customer` to `product` |

---

## 6. `campaign_type`

**Purpose:** Campaign type lookup (3-letter codes).

| | |
|---|---|
| **Primary key** | `campaign_type_id` |
| **Foreign keys** | None |
| **Important columns** | `campaign_type_name` (unique), `campaign_type_description`, `created_date` |
| **Relationships** | Referenced by `campaign.campaign_type_id` |

---

## 7. `campaign`

**Purpose:** Marketing campaign definition and lifecycle.

| | |
|---|---|
| **Primary key** | `campaign_id` |
| **Foreign keys** | `campaign_type_id` → `campaign_type(campaign_type_id)` |
| **Important columns** | `campaign_code` (unique), `campaign_name`, `campaign_description`, `start_date`, `end_date`, `status` (`PLANNED`/`ACTIVE`/`PAUSED`/`COMPLETED`/`CANCELLED`), `created_date` |
| **Relationships** | Belongs to one `campaign_type`. Referenced by `campaign_product`, `campaign_audience`, `communication_delivery`, `response`, `experiment`, `marketing_event` |

---

## 8. `campaign_product`

**Purpose:** Products associated with a campaign (unique per campaign–product).

| | |
|---|---|
| **Primary key** | `campaign_product_id` |
| **Foreign keys** | `campaign_id` → `campaign(campaign_id)`; `product_id` → `product(product_id)` |
| **Important columns** | `created_date`; unique `(campaign_id, product_id)` |
| **Relationships** | Links `campaign` to `product` |

---

## 9. `campaign_audience`

**Purpose:** Customers selected or excluded for a campaign.

| | |
|---|---|
| **Primary key** | `campaign_audience_id` |
| **Foreign keys** | `campaign_id` → `campaign(campaign_id)`; `cgid` → `customer(cgid)` |
| **Important columns** | `audience_status` (`SELECTED`/`EXCLUDED`), `selection_date`, `exclusion_flag`, `exclusion_reason`, `created_date` |
| **Relationships** | Links `campaign` to `customer` |

---

## 10. `communication_channel`

**Purpose:** Communication channel reference (e.g. delivery medium).

| | |
|---|---|
| **Primary key** | `channel_id` |
| **Foreign keys** | None |
| **Important columns** | `channel_code` (unique), `channel_name`, `channel_description`, `created_date` |
| **Relationships** | Referenced by `communication_template`, `communication_delivery`, `interaction`, `consent`, `marketing_event` |

---

## 11. `communication_template`

**Purpose:** Message templates for a channel.

| | |
|---|---|
| **Primary key** | `template_id` |
| **Foreign keys** | `channel_id` → `communication_channel(channel_id)` |
| **Important columns** | `template_name`, `subject`, `template_content`, `version`, `active_flag`, `created_date` |
| **Relationships** | Belongs to one `communication_channel`. Referenced by `communication_delivery` |

---

## 12. `communication_delivery`

**Purpose:** Scheduled/sent campaign communications to customers.

| | |
|---|---|
| **Primary key** | `delivery_id` |
| **Foreign keys** | `campaign_id` → `campaign(campaign_id)`; `cgid` → `customer(cgid)`; `template_id` → `communication_template(template_id)`; `channel_id` → `communication_channel(channel_id)` |
| **Important columns** | `scheduled_date`, `sent_date`, `delivery_status` (`SENT`/`DELIVERED`/`FAILED`/`BOUNCED`), `failure_reason`, `created_date` |
| **Relationships** | Links `campaign`, `customer`, `communication_template`, and `communication_channel`. Referenced by `interaction`, `response` |

---

## 13. `interaction`

**Purpose:** Customer interactions tied to a delivery.

| | |
|---|---|
| **Primary key** | `interaction_id` |
| **Foreign keys** | `delivery_id` → `communication_delivery(delivery_id)`; `cgid` → `customer(cgid)`; `interaction_channel` → `communication_channel(channel_id)` |
| **Important columns** | `interaction_type`, `interaction_date`, `interaction_value`, `created_date` |
| **Relationships** | Belongs to one `communication_delivery` and one `customer`; channel via `communication_channel` |

---

## 14. `response`

**Purpose:** Customer responses to campaign deliveries.

| | |
|---|---|
| **Primary key** | `response_id` |
| **Foreign keys** | `campaign_id` → `campaign(campaign_id)`; `cgid` → `customer(cgid)`; `delivery_id` → `communication_delivery(delivery_id)` |
| **Important columns** | `response_type`, `response_date`, `response_value`, `response_status`, `created_date` |
| **Relationships** | Links `campaign`, `customer`, and `communication_delivery` |

---

## 15. `consent`

**Purpose:** Customer consent / opt-out by channel, with effective dates.

| | |
|---|---|
| **Primary key** | `consent_id` |
| **Foreign keys** | `cgid` → `customer(cgid)`; `channel_id` → `communication_channel(channel_id)` |
| **Important columns** | `consent_type`, `consent_status` (`CONSENTED`/`OPTED_OUT`), `effective_from`, `effective_to`, `source`, `created_date` |
| **Relationships** | Links `customer` to `communication_channel` |

---

## 16. `preference`

**Purpose:** Customer preference records with effective dates.

| | |
|---|---|
| **Primary key** | `preference_id` |
| **Foreign keys** | `cgid` → `customer(cgid)` |
| **Important columns** | `preference_type`, `preference_value`, `effective_from`, `effective_to`, `created_date` |
| **Relationships** | Many preferences per `customer` |

---

## 17. `transaction`

**Purpose:** Customer financial transactions.

| | |
|---|---|
| **Primary key** | `transaction_id` |
| **Foreign keys** | `cgid` → `customer(cgid)` |
| **Important columns** | `transaction_date`, `transaction_type`, `transaction_amount`, `currency`, `channel`, `status` (`COMPLETED`/`REVERSED`/`PENDING`), `created_date` |
| **Relationships** | Belongs to one `customer`. Referenced by `transaction_product` |

---

## 18. `transaction_product`

**Purpose:** Product line items on a transaction.

| | |
|---|---|
| **Primary key** | `transaction_product_id` |
| **Foreign keys** | `transaction_id` → `transaction(transaction_id)`; `product_id` → `product(product_id)` |
| **Important columns** | `quantity`, `unit_amount`, `created_date` |
| **Relationships** | Links `transaction` to `product` |

---

## 19. `experiment`

**Purpose:** Experiments run against a campaign.

| | |
|---|---|
| **Primary key** | `experiment_id` |
| **Foreign keys** | `campaign_id` → `campaign(campaign_id)` |
| **Important columns** | `experiment_name`, `hypothesis`, `start_date`, `end_date`, `status` (`PLANNED`/`ACTIVE`/`COMPLETED`/`CANCELLED`), `created_date` |
| **Relationships** | Belongs to one `campaign`. Referenced by `experiment_assignment` |

---

## 20. `experiment_assignment`

**Purpose:** Customer assignment to an experiment variant (unique per experiment–customer).

| | |
|---|---|
| **Primary key** | `assignment_id` |
| **Foreign keys** | `experiment_id` → `experiment(experiment_id)`; `cgid` → `customer(cgid)` |
| **Important columns** | `variant`, `assignment_date`, `created_date`; unique `(experiment_id, cgid)` |
| **Relationships** | Links `experiment` to `customer` |

---

## 21. `marketing_event`

**Purpose:** Marketing event log for a customer and campaign.

| | |
|---|---|
| **Primary key** | `event_id` |
| **Foreign keys** | `cgid` → `customer(cgid)`; `campaign_id` → `campaign(campaign_id)`; `channel_id` → `communication_channel(channel_id)` (nullable) |
| **Important columns** | `event_type`, `event_timestamp`, `event_value`, `source_system`, `created_date` |
| **Relationships** | Links `customer` and `campaign`; optional `communication_channel` |
