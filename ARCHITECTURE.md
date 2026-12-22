# Architecture

DBA selects a version-appropriate utility → reviews privileges and scope → runs manually using an approved SQL client → interprets evidence → independently verifies next steps.

Utilities are independent SQL files, no service, no private chatbot dependency, no network clients, no automatic remediation. The manifest records documented views and query counts. The standard-library test suite checks the exact supported file set and rejects unsafe tokens and SQL*Plus directives; it is not a general SQL parser, Oracle semantic validator, or security boundary.

Verification levels: documentation reviewed (official release reference), offline checked (tests without DB), live validated (actual release and sanitized results in authorized nonproduction). Record them separately.