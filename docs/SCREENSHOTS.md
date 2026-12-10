# Screenshots & screen recording checklist

Run the app on one device/simulator and capture:

- [ ] Loading — cold start skeleton list (wait through the 5s mock delay)
- [ ] Notices — All filter with unread “New” badges and faded read items
- [ ] Notice opened — expanded body in place
- [ ] Empty — overflow → Force empty list → reload
- [ ] Error — overflow → Fail next load once → Retry
- [ ] Save failed — overflow → Fail next save once → open unread notice → snackbar Retry

Recording (~30s): open app → wait for list → expand a notice → arm fail-save → mark/open another → show rollback snackbar → Retry.

Save files here when ready:

```
docs/screenshots/
docs/demo.mp4
```
