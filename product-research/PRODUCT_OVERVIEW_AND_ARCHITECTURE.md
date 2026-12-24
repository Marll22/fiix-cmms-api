# Fiix CMMS (Rockwell Automation) — Product Overview & Architecture

**Target @Marll22 Repository:** `Marll22/fiix-cmms-api` (alongside 7 other forked Fiix repos in `@Marll22`)
**Category:** Cloud CMMS / Industrial Maintenance Platform (part of Rockwell Automation)
**Primary Industries:** Manufacturing, Industrial Plants, Food & Beverage, Automotive, Mining, Energy

## 1. Core Architecture & Data Model
Fiix (formerly Maintenance Assistant, acquired by Rockwell Automation) uses a strongly-typed object-relational CMMS data model exposed through a unified JSON-over-HTTP **CRUD + RPC API** (`macmms.com`) rather than conventional RESTful resource URLs.

### Primary Business Objects
- **Assets & Facilities:** Hierarchical `Asset` records (facilities, locations, equipment, tools, rotating assets) with parent-child relationships, criticality, and asset events.
- **Work Orders & Scheduled Maintenance:** `WorkOrder`, `WorkOrderTask`, `WorkOrderAsset`, `WorkOrderStatus`, `ScheduledMaintenance`, `ScheduledMaintenancePart`, and `ScheduleTrigger` (time, meter, and event triggers).
- **Parts, Stock & Purchasing:** `Part`, `Stock`, `PurchaseOrder`, `PurchaseOrderLineItem`, `Receipt`, `Business` (vendors/suppliers), and `ChargeDepartment` / `Account`.
- **Meters & IIoT:** `MeterReading` and `AssetEvent` objects designed for high-frequency industrial/PLC/SCADA ingestion (Rockwell FactoryTalk, serial port readers, Node.js meter handlers).
- **Users, Groups & Sites:** Multi-site access control (`GetAccessibleSites` RPC), `User`, `UserGroup`, and `Calendar`.

## 2. Standout Differentiators for Nuvolo Bot to Study
1. **Unified CRUD + RPC Protocol:** Single endpoint (`/api/`) accepting typed `AddRequest`, `FindRequest`, `ChangeRequest`, `RemoveRequest`, `BatchRequest`, and `RpcRequest` envelopes—enables atomic batch operations and server-side business RPCs.
2. **Deep Industrial OT/IIoT Integration:** Native Rockwell Automation ecosystem plus open-source reference handlers (`serial-port-reader`, `node-JS-meter-reading-handler`) for direct PLC/meter-to-WO automation.
3. **Official Multi-Language SDKs:** Open-source Java, JavaScript (`fiix-cmms-client`), plus community Python and .NET clients.

## Verified Sources
- https://fiixlabs.github.io/api-documentation/guide-nosdk.html
- https://github.com/fiixlabs/fiix-cmms-api
- https://github.com/fiixlabs/fiix-cmms-api-java-examples
- https://apis.io/apis/fiix-software/fiix-cmms-api/