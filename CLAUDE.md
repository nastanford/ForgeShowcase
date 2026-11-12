# Development Standards
- **ColdFusion:** Pure CFScript only; no CFML tags in CFC business logic. Maintain Adobe ColdFusion and Lucee compatibility.
- **Formatting:** 2-space indentation; opening braces on a new line. Use ternaries when they improve readability.
- **Architecture:** Follow MVC. Controllers coordinate, Services handle business logic, DAOs handle database access. Keep SQL out of controllers and views.
- **Database:** Use snake_case for tables/columns. Primary keys: `id`. Audit fields: `created_at`, `updated_at`, `created_by`, `updated_by`. Always use parameterized queries.
- **Security:** Validate input, encode output, prevent SQL injection, XSS, and CSRF. Never expose secrets. Enforce server-side authorization.
- **Code Quality:** Prioritize readable, maintainable code. Avoid duplication, unnecessary complexity, and unrelated changes. Follow existing project conventions.
- **Testing:** Run relevant tests after changes. Never claim tests passed unless actually executed.
- **Response Style:** Provide minimal, targeted code diffs without conversational fluff. Explain important tradeoffs when necessary.