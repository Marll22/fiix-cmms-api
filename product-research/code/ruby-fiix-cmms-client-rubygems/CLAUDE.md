# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Ruby client gem for the Fiix CMMS (Computerized Maintenance Management System) REST API. Requires Ruby >= 3.2.0. Zero runtime dependencies (uses stdlib: net/http, openssl, json).

**Goal:** Idiomatic Ruby gem covering the full Fiix CMMS API surface, usable standalone or in Rails apps.

### Reference Clients

- **Python** (`Saint-Solutions/python-fiix-cmms-client`): HMAC-SHA256 auth, 5 operations.
- **JS** (`fiixlabs/fiix-cmms-client-js` v2.41.0): 8 operations including FindByIdRequest, RpcRequest, and file upload.

This gem covers all 8 operations.

## Commands

- **Install dependencies:** `bin/setup` or `bundle install`
- **Run all tests:** `bundle exec rake test` (or just `rake`, test is the default task)
- **Run a single test file:** `bundle exec ruby -Ilib:test test/ruby/fiix/cmms/test_api_client.rb`
- **Run a single test method:** `bundle exec ruby -Ilib:test test/ruby/fiix/cmms/test_api_client.rb --name test_find_sends_find_request`
- **Interactive console:** `bin/console`
- **Install gem locally:** `bundle exec rake install`

## Architecture

- **Module namespace:** `Ruby::Fiix::Cmms::Client`
- **Entry point:** `lib/ruby/fiix/cmms/client.rb` — requires all modules, provides `configure` / `reset_configuration!`
- **Core files:**
  - `client/version.rb` — `VERSION` constant
  - `client/errors.rb` — `Error`, `ConfigurationError`, `ApiError`, `ConnectionError`
  - `client/configuration.rb` — credential holder with `validate!`
  - `client/auth.rb` — `Auth.base_url` and `Auth.sign` (HMAC-SHA256)
  - `client/response.rb` — wraps `Net::HTTPResponse` with `body`, `success?`, `status`, `[]`, `to_h`
  - `client/api_client.rb` — `ApiClient` class with 8 operations: `create`, `find`, `find_by_id`, `update`, `delete`, `rpc`, `batch`, `upload_file`
- **Test framework:** Minitest + WebMock (tests in `test/`)
- **Type signatures:** `sig/` directory (RBS)

## Development Principles

### TDD (Test-Driven Development)

Follow the Red-Green-Refactor cycle strictly:
1. **Red:** Write a failing test first — no production code without a failing test.
2. **Green:** Write the minimum code to make the test pass.
3. **Refactor:** Clean up while keeping tests green.

Tests go in `test/` using Minitest. Write tests before implementation, not after.

### Clean Code (Uncle Bob)

- **Small functions:** Each method does one thing. If a method needs a comment to explain *what* it does, it should be extracted or renamed.
- **Meaningful names:** Classes, methods, and variables should reveal intent. No abbreviations or cryptic names.
- **Single Responsibility Principle:** Each class has one reason to change.
- **One level of abstraction per function:** Don't mix high-level orchestration with low-level details in the same method.
- **No dead code:** Don't leave commented-out code, unused methods, or unreachable branches.
- **DRY but not premature:** Extract duplication only when the pattern is clear (Rule of Three).
- **Command-Query Separation:** Methods either do something (command) or return something (query), not both.
- **Prefer exceptions over error codes:** Use custom error classes inheriting from `Ruby::Fiix::Cmms::Client::Error`.
