# Questions related to errors

### After reinstalling the docker containers, I get this error when accessing to the tool:

```
Error connecting to the backend service. gets all failed: can't access property "code", Ie.error is null
```

If you encounter this error, please access your browser's local storage and delete the `jwt` key. This action will prompt the system to require you to log in again.