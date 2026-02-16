Diagnose and fix build errors in the Angrezi project.

Steps:
1. Build using `mcp__xcodebuildmcp__build_sim_name_proj`
2. Parse all errors and warnings
3. For each error:
   - Read the file at the error location
   - Understand the root cause
   - Apply the fix using Edit
4. Rebuild to verify fixes
5. Repeat until zero errors
