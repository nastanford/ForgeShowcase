# Skill: Database & Model Conventions

## Schema Naming
- Tables: Plural snake_case (e.g., `user_accounts`).
- Cross-reference tables: Joined with underscore (e.g., `users_roles`).
- CFC Models: Singular PascalCase matching table concept (e.g., `User.cfc`).

## Foreign Keys & Auditing
- Primary Key: `id`
- User Tracking: `created_by` and `updated_by` store the integer `id` of the user.