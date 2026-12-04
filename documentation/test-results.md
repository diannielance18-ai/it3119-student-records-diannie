# Student Records System – Test Results

**Project:** IT3119 Student Records System  
**Test Environment:** Production Deployment  
**Production URL:** https://it3119-student-records-diannie.vercel.app/

## Test Results

| Test | Expected Result | Actual Result | PASS/FAIL |
|---|---|---|---|
| Operator A Sign In | Student list and course choices load. | | |
| Add TEST-LIVE | One test record appears and remains after refresh. | | |
| Edit TEST-LIVE | Edited value persists and updated_at changes. | | |
| Duplicate Student Number | Database rejects duplicate; no duplicate row appears. | | |
| Duplicate Email | Database rejects duplicate; no duplicate row appears. | | |
| Search Matching Record | Matching records appear. | | |
| Search Unmatched Record | "No matching records" appears. | | |
| Course Report | Function count matches SQL count. | | |
| Operator B Access | Sees shared records and can edit TEST-LIVE. | | |
| Sign Out | Record panel hides and sign-in form returns. | | |
| Delete TEST-LIVE | Record disappears after confirmation and refresh. | | |
| Anonymous Data Access | No student rows are accessible. | | |
| Unlisted Operator C | Cannot access student records or course options. | | |
| Unauthorized Insert | Database rejects the insert because of RLS. | | |
| Registration Before Approval | New user cannot access records. | | |
| Registration After Approval | Approved user can access shared records. | | |

**Note:** Actual Result and PASS/FAIL must remain blank until each test is personally completed.