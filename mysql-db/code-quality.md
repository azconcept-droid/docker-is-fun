
---

# ✅ 1️⃣ Code Review Checklist Template (Backend)

<!-- Use this when reviewing PRs or your own code. -->

---

## 🧠 Architecture & Structure

* [x] Is the feature placed in the correct module?
* [ ] Is business logic inside services (not controllers)?
* [ ] Is database logic separated from business logic?
* [ ] Is dependency injection used correctly?
* [ ] No circular dependencies?

---

## 📖 Readability

* [ ] Clear and descriptive function names?
* [ ] Variables meaningful (not `data`, `tmp`, `x`)?
* [ ] Functions small and focused?
* [ ] No unnecessary comments?
* [ ] Code formatting consistent (ESLint/Prettier)?

---

## 🔒 Security

* [ ] DTO validation implemented?
* [ ] Sensitive data excluded from responses?
* [ ] No hardcoded secrets?
* [ ] Proper auth guards used?
* [ ] Role checks enforced where necessary?

---

## ⚡ Performance

* [ ] No N+1 queries?
* [ ] Relations loaded efficiently?
* [ ] Queries optimized?
* [ ] Indexes used on frequently filtered fields?
* [ ] No blocking synchronous operations?

---

## 🛑 Error Handling

* [ ] Proper HTTP exceptions used?
* [ ] Edge cases handled?
* [ ] Meaningful error messages?
* [ ] No raw `throw new Error()` in controllers?

---

## 🧪 Testing

* [ ] Unit tests written?
* [ ] Edge cases covered?
* [ ] Mocks used properly?
* [ ] No fragile test dependencies?

---

# ✅ 2️⃣ Backend Production Readiness Checklist

This is what makes code “production-grade”.

---

## 🔐 Security

* [ ] HTTPS enabled
* [ ] Rate limiting configured
* [ ] CORS configured correctly
* [ ] Helmet or similar security headers
* [ ] Password hashing implemented (bcrypt)
* [ ] JWT/session properly secured
* [ ] No passwords returned in API

---

## 📊 Logging & Monitoring

* [ ] Structured logging (not console.log)
* [ ] Error logging centralized
* [ ] Health check endpoint exists
* [ ] Metrics exposed (Prometheus or similar)

---

## 🧱 Database

* [ ] Proper migrations used
* [ ] No `synchronize: true` in production
* [ ] Connection pooling configured
* [ ] Transactions used for critical operations
* [ ] Indexes defined properly

---

## 🚀 Deployment

* [ ] Environment variables managed properly
* [ ] Dockerized (if applicable)
* [ ] No dev dependencies in production build
* [ ] CI/CD pipeline configured

---

## 🔁 Reliability

* [ ] Graceful shutdown implemented
* [ ] Retry logic for external services
* [ ] Timeout handling
* [ ] No memory leaks

---

# ✅ 3️⃣ NestJS-Specific Code Quality Audit Guide

This is tailored specifically to **NestJS**.

---

## 🧩 Module Design

* One module per domain (Users, Auth, Projects)
* Avoid “God modules”
* Shared logic placed in `common/`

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

---

## 🛠 Service Best Practices

Service should:

* Contain business logic
* Be reusable
* Be easily testable

Avoid:

```js
// 300+ line service methods
```

---

## 🗄 TypeORM Best Practices

When using **TypeORM**:

* Use relations properly
* Avoid lazy loading abuse
* Use transactions when creating related entities
* Avoid raw queries unless necessary
* Always validate before saving

---

## 🔐 Auth Implementation

If using guards:

* Custom decorators clean?
* Role-based guards reusable?
* No duplicated auth logic?

---

## 📦 DTO Usage

* All inputs must use DTOs
* Validation decorators present
* Output DTOs used (avoid leaking entity structure)

---

## 🧪 Testing Strategy

* Unit test services
* Mock repositories
* Avoid hitting real DB in unit tests

---

# 🏆 Bonus: What Senior Developers Look For

When reviewing backend code, senior engineers check:

* Can this scale?
* Can this break under load?
* Is this secure?
* Is it easy to extend?
* Can a new dev understand it in 10 minutes?

---
