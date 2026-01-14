---
name: status
description: Check Langfuse connection status and configuration
---

Check if Langfuse is properly configured by verifying:

1. **Environment Variables**: Check if the following are set:
   - `TRACE_TO_LANGFUSE` - Should be "true" to enable tracing
   - `CC_LANGFUSE_PUBLIC_KEY` or `LANGFUSE_PUBLIC_KEY` - Langfuse public API key
   - `CC_LANGFUSE_SECRET_KEY` or `LANGFUSE_SECRET_KEY` - Langfuse secret API key
   - `CC_LANGFUSE_HOST` or `LANGFUSE_HOST` - Langfuse server URL (optional, defaults to cloud.langfuse.com)

2. **Python Package**: Verify that the `langfuse` Python package is installed by running:
   ```bash
   python3 -c "import langfuse; print('Langfuse version:', langfuse.__version__)"
   ```

3. **Connection Test**: If credentials are available, attempt a simple API call to verify connectivity.

Report the status to the user with clear instructions for any missing configuration.
