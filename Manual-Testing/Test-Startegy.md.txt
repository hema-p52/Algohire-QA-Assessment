# Part 7 – Test Strategy
## Shady Meadows B&B – Quality Assurance Strategy

### 1. Testing Approach

The testing strategy focuses on ensuring that guests can search for rooms, make bookings and receive confirmation, while administrators can manage rooms and reservations reliably.

Testing will be performed at multiple levels, including UI, API, integration and database testing. Both positive and negative scenarios will be covered.

### 2. Test Pyramid

- **Unit Testing:** Validate individual functions such as date validation, price calculations and input validation.
- **API Testing:** Verify booking creation, retrieval, updates, deletion, authentication and invalid requests using Postman.
- **UI Testing:** Validate room search, booking forms, confirmation messages and admin operations using Selenium.
- **Exploratory Testing:** Investigate unexpected behaviour, usability issues and edge cases manually.

API and unit tests should form the foundation because they are faster and easier to maintain. UI automation should focus on important end-to-end workflows.

### 3. Smoke, Regression and Release Testing

**Smoke Testing**
- Verify that the homepage loads.
- Verify that room details are displayed.
- Check room availability.
- Complete a basic booking.
- Verify admin login.

**Regression Testing**
- Recheck booking creation and retrieval.
- Verify date and guest information.
- Verify room availability after booking.
- Test admin booking updates.
- Verify authentication and authorization.
- Check that existing functionality works after changes.

**Release Checklist**
- All critical test cases pass.
- No open critical or high-severity defects.
- Booking and availability APIs work correctly.
- Invalid inputs are handled properly.
- Admin access is protected.
- Regression testing is completed.
- Test evidence and results are documented.

### 4. Test Data Management

Use separate test data for valid bookings, invalid dates, duplicate bookings, missing fields and boundary values.

Avoid using real customer information. Use identifiable test accounts and bookings.

Clean up temporary bookings after testing to avoid affecting other test executions.

### 5. Flaky Test Management

Flaky tests may occur because of slow page loading, network delays, dynamic elements or shared test data.

To reduce flaky tests:
- Use explicit waits instead of fixed sleeps.
- Use stable locators.
- Keep test data independent.
- Avoid unnecessary test dependencies.
- Capture screenshots and logs when failures occur.
- Retry only when the failure is known to be transient; do not hide genuine defects through repeated retries.

### 6. Quality Metrics

1. **Test Pass Rate:** Percentage of executed test cases that pass.
2. **Defect Density:** Number of defects identified relative to the tested functionality or module.
3. **Defect Leakage:** Defects discovered after release compared with total defects identified.

These metrics help evaluate test coverage and product quality.

### 7. Five Prioritized Product Improvements

| Priority | Improvement | Reason |
|---|---|---|
| P1 | Prevent overlapping bookings | Avoid double booking of rooms. |
| P1 | Improve booking date validation | Reject checkout dates earlier than check-in dates. |
| P1 | Strengthen guest and room data integrity | Prevent invalid references and inconsistent records. |
| P2 | Improve input validation | Reject invalid phone numbers and symbols-only names. |
| P2 | Improve API error handling | Return consistent and meaningful validation responses. |

### 8. Conclusion

A combination of manual, automated, API and database testing will improve the reliability of the Shady Meadows B&B application. Priority should be given to booking accuracy, data integrity, input validation and secure administration. Continuous regression testing and defect tracking will help maintain product quality during future releases.