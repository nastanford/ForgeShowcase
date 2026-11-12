# ForgeCF TODO

## Completed

- [x] Router
- [x] Dispatcher
- [x] FrontController
- [x] Views
- [x] Layouts
- [x] Dependency Injection
- [x] Create Task
- [x] Read Tasks
- [x] Update Task
- [x] Delete Task
- [x] Redirect Support
- [x] Edit Screen
- [x] Bootstrap UI

## Current Status

- 52 passing tests
- 0 failing tests
- 0 errors

## Next Priorities

### Testing

- [ ] Review Update test coverage
- [ ] Verify edit link coverage
- [ ] Verify update form action coverage

### Validation

- [ ] Required field validation
- [ ] Title cannot be blank
- [ ] Validation messages

### Flash Messages

- [ ] Task created successfully
- [ ] Task updated successfully
- [ ] Task deleted successfully

### Virtual Directory Support

- [ ] Support IIS virtual directories
- [ ] Configurable application base path

### Clean URLs

- [ ] IIS rewrite documentation
- [ ] CommandBox rewrite documentation
- [ ] Remove /index.cfm from URLs

### Framework Helpers

- [ ] redirect() helper
- [ ] render() helper

### Future

- [ ] Build first real application using ForgeCF

## Prompt for next Session

ForgeCF Project Context

I am building a lightweight ColdFusion MVC framework called ForgeCF.

Current Status

52 passing tests
0 failing
0 errors

Completed Features

✅ Router
✅ Dispatcher
✅ FrontController
✅ Views
✅ Layouts
✅ Dependency Injection
✅ Create Task
✅ Read Tasks
✅ Update Task
✅ Delete Task
✅ Redirects
✅ Bootstrap UI
✅ Edit screen
✅ TaskRepository.findAll()
✅ TaskRepository.findById()
✅ TaskRepository.add()
✅ TaskRepository.update()
✅ TaskRepository.delete()

Current URLs

/index.cfm/tasks
/index.cfm/tasks/create
/index.cfm/tasks/1/edit

Clean URLs are intentionally postponed.

Coding Preferences

- One file at a time
- Small incremental changes
- TDD first
- Tell me exactly what file to open
- Tell me exactly what code to add/change
- Keep explanations short
- Use 2-space indentation
- Do not redesign the framework unless necessary
- Keep code easy to copy/paste

Last Completed Work

CRUD is complete.
52 tests passing.
Edit button added.
Edit form works.
Update works end-to-end in browser testing.

Next Priority

Review Update test coverage and then begin Validation support.

Please pick up from here and guide me one file at a time.
