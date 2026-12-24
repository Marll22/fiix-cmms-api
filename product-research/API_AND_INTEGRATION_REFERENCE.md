# Fiix CMMS — API & Integration Reference

## 1. Endpoint & Authentication (HMAC-SHA256)
- **Endpoint Pattern:** `https://<company>.macmms.com/api/?appKey={appKey}&accessKey={accessKey}&signatureMethod=HmacSHA256&signatureVersion=1`
- **Signing:** Every request is signed with `HmacSHA256` using the account `secretKey` over the canonical request URL/parameters (sent in the `Authorization` header).
- **Content-Type:** `application/json` (HTTP POST for all CRUD/RPC requests).

## 2. Request Types (verified from `specs/fiix-nosdk-guide.html`)
- **CRUD Requests:** `AddRequest`, `FindRequest` (with `filters`, `fields`, `maxObjects`, `startIndex`), `ChangeRequest`, `RemoveRequest`, and `BatchRequest` (multiple operations in one HTTP call).
- **RPC Requests (`RpcRequest`):** Server-side business operations identified by `name` (e.g., `Calendar`, `DashboardWidget`, `GetAccessibleSites`, etc.).
- **File Uploads:** Dedicated multipart/binary upload flow for attaching manuals/photos to Assets and Work Orders.

## 3. Collected Specs & Public Code
- `specs/fiix-nosdk-guide.html` — Full official Fiix No-SDK API Documentation (74 KB).
- `code/fiix-cmms-client-npm/` — Unpacked official npm package `fiix-cmms-client@2.41.0` (full JS client source `src/fiix-cmms-client.js`, unit tests, and dist bundle).

Additional forked repos in `@Marll22`:
- `fiix-cmms-api`, `fiix-cmms-client-js`, `fiix-cmms-client-java`, `fiix-cmms-api-java-examples`, `serial-port-reader`, `node-JS-meter-reading-handler`, `python-fiix-cmms-client`, `FiixCmms.Client.Net`.

## Verified Sources
- https://fiixlabs.github.io/api-documentation/guide-nosdk.html
- https://registry.npmjs.org/fiix-cmms-client