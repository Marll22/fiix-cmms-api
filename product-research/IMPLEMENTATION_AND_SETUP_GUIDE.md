# Fiix CMMS — Implementation & Setup Guide

## 1. Implementation Phases
1. **Site & Asset Hierarchy Design:** Define Sites, Facilities, Areas, Production Lines, and Equipment hierarchies; map Charge Departments and Cost Accounts.
2. **Master Data Migration:** Import Assets, Parts/Stock rooms, Vendors (`Business`), Users, and User Groups.
3. **PM & Trigger Configuration:** Set up `ScheduledMaintenance` templates with time-based, `MeterReading`, or `AssetEvent` triggers.
4. **API & OT/ERP Integration Setup:**
   - Generate Fiix API credentials (`appKey`, `accessKey`, `secretKey`) for HMAC-SHA256 signing.
   - Connect PLC/SCADA/IIoT meter feeds (e.g., via `node-JS-meter-reading-handler` or Rockwell FactoryTalk) and ERP purchasing/inventory syncs.
5. **Pilot & Go-Live:** Validate mobile technician workflows, barcode scanning, parts checkout, and PM compliance reporting before multi-plant rollout.

## Verified Sources
- https://fiixlabs.github.io/api-documentation/guide-nosdk.html
- https://github.com/fiixlabs/fiix-cmms-api-java-examples