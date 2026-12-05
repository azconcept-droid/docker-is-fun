# NestJS Code Quality Checklists

---

# ✅ 1️⃣ Code Review Checklist (Backend)

<!-- Use this when reviewing PRs or your own code. -->

---

## 🧠 Architecture & Structure

* [ ] Is the feature placed in the correct module?
* [ ] Is business logic inside services (not controllers)?
* [ ] Is database logic separated from business logic?
* [ ] Is dependency injection used correctly?
* [ ] No circular dependencies?
* [ ] Single Responsibility Principle followed per class/service?
* [ ] No fat constructors — logic deferred to service methods?

---

## 📖 Readability

* [ ] Clear and descriptive function names?
* [ ] Variables meaningful (not `data`, `tmp`, `x`)?
* [ ] Functions small and focused (single task)?
* [ ] No unnecessary comments (code is self-documenting)?
* [ ] Code formatting consistent (ESLint/Prettier)?
* [ ] Complex logic has inline explanation comments?
* [ ] No dead code or commented-out blocks left in?

---

## 🔒 Security

* [ ] DTO validation implemented (class-validator)?
* [ ] Sensitive data excluded from responses?
* [ ] No hardcoded secrets or credentials?
* [ ] Proper auth guards used?
* [ ] Role checks enforced where necessary?
* [ ] Input sanitized to prevent injection attacks (SQL/NoSQL)?
* [ ] Response DTOs used — entity structure not leaked?
* [ ] Pagination limits enforced to prevent data dumps?

---

## ⚡ Performance

* [ ] No N+1 queries?
* [ ] Relations loaded efficiently (select only needed columns)?
* [ ] Queries optimized and not over-fetching?
* [ ] Indexes used on frequently filtered/sorted fields?
* [ ] No blocking synchronous operations in async context?
* [ ] Caching considered for expensive or repeated queries?
* [ ] Bulk inserts used instead of looping single inserts?

---

## 🛑 Error Handling

* [ ] Proper NestJS HTTP exceptions used (NotFoundException, etc.)?
* [ ] Edge cases and null/undefined handled?
* [ ] Meaningful, user-safe error messages returned?
* [ ] No raw `throw new Error()` in controllers?
* [ ] Errors logged before being thrown (for traceability)?
* [ ] Global exception filter in place?

---

## 🧪 Testing

* [ ] Unit tests written for service methods?
* [ ] Edge cases and failure paths covered?
* [ ] Mocks used properly — no real DB hits in unit tests?
* [ ] No brittle test dependencies (hardcoded IDs, ordering)?
* [ ] Test descriptions clearly state what is being tested?
* [ ] e2e tests exist for critical endpoints?

---

# ✅ 2️⃣ Backend Production Readiness Checklist

---

## 🔐 Security

* [ ] HTTPS enabled
* [ ] Rate limiting configured (Throttler)
* [ ] CORS configured correctly (not wildcard in prod)
* [ ] Helmet or equivalent security headers applied
* [ ] Passwords hashed with bcrypt (never stored plain)
* [ ] JWT/session tokens properly secured and short-lived
* [ ] Passwords never returned in any API response
* [ ] CSRF protection considered for cookie-based auth
* [ ] Secrets rotated — no long-lived hardcoded keys

---

## 📊 Logging & Monitoring

* [ ] Structured logging used — no bare `console.log`
* [ ] Error logging centralized (Winston, Pino, etc.)
* [ ] Health check endpoint exists (`/health`)
* [ ] Metrics exposed (Prometheus or equivalent)
* [ ] Request/response logging with correlation IDs
* [ ] Alerts configured for critical error spikes
* [ ] Slow query logging enabled in DB

---

## 🧱 Database

* [ ] Proper migrations used — no manual schema edits
* [ ] `synchronize: true` disabled in production
* [ ] Connection pooling configured appropriately
* [ ] Transactions used for multi-step critical operations
* [ ] Indexes defined on foreign keys and filter columns
* [ ] DB credentials rotated and stored in a secrets manager
* [ ] Read replicas used for heavy read traffic
* [ ] Backup and restore strategy defined and tested

---

## 🚀 Deployment

* [ ] Environment variables managed via `.env` + secrets vault
* [ ] Dockerized with multi-stage build to minimize image size
* [ ] Dev dependencies excluded from production build
* [ ] CI/CD pipeline configured with lint, test, and build steps
* [ ] Container runs as non-root user
* [ ] Resource limits set (CPU/memory) in container config
* [ ] Zero-downtime deployment strategy in place (rolling/blue-green)

---

## 🔁 Reliability

* [ ] Graceful shutdown implemented (`app.enableShutdownHooks`)
* [ ] Retry logic with exponential backoff for external services
* [ ] Request timeout handling configured
* [ ] Memory leak checks done (no uncleared intervals/listeners)
* [ ] Circuit breaker pattern used for unreliable dependencies
* [ ] Idempotency handled for critical write operations

---

# ✅ 3️⃣ NestJS-Specific Code Quality Audit Guide

---

## 🧩 Module Design

* [ ] One module per domain (Users, Auth, Projects, etc.)
* [ ] No "God modules" containing unrelated features
* [ ] Shared/reusable logic placed in `common/` or `shared/` module
* [ ] Modules export only what other modules need
* [ ] Barrel files (`index.ts`) used for clean module imports

---

## 🎯 Controller Best Practices

Controller should:

* Accept request
* Validate input
* Call service
* Return response

Controller should NOT:

* Access database directly
* Contain business logic
* Handle heavy processing

Additional checks:

* [ ] Route version prefix used where applicable (`@Controller('v1/...')`)
* [ ] Swagger decorators added for all endpoints (`@ApiOperation`, `@ApiResponse`)

---

## 🛠 Service Best Practices

Service should:

* Contain all business logic
* Be reusable and injectable
* Be easily testable (no direct DB calls)

Avoid:

```js
// 300+ line service methods — break into private helper methods
```

Additional checks:

* [ ] Services do not call other controllers
* [ ] External API calls abstracted into dedicated adapter/client classes

---

## 🗄 TypeORM Best Practices

* [ ] Relations configured properly (OneToMany, ManyToOne, etc.)
* [ ] Lazy loading avoided in performance-sensitive paths
* [ ] Transactions used when creating/updating related entities
* [ ] Raw queries avoided unless necessary
* [ ] Entities validated before saving
* [ ] QueryBuilder used for complex queries — not string concatenation
* [ ] Select only required columns — never `SELECT *` in tight loops

---

## 🔐 Auth & Guards

* [ ] Custom decorators clean and reusable?
* [ ] Role-based guards reusable across modules?
* [ ] No duplicated auth logic across controllers?
* [ ] Public routes explicitly decorated (`@Public()`) — default is protected?
* [ ] Guard order correct (auth before roles)?

---

## 📦 DTO Usage

* [ ] All inputs use DTOs with class-validator decorators
* [ ] Response DTOs used — entity structure not exposed directly
* [ ] DTOs use `@Expose()` and `plainToInstance` for transformation
* [ ] `ValidationPipe` with `whitelist: true` applied globally
* [ ] Partial DTOs (`PartialType`) used for update endpoints

---

## 🧪 Testing Strategy

* [ ] Unit test services
* [ ] Mock repositories — no real DB hits in unit tests
* [ ] e2e tests cover critical endpoints
* [ ] Test descriptions clearly state what is being tested

---
