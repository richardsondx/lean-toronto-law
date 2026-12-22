# Toronto Chapter 363 · Building permit Rules review

This source review covers permit classes and routes, inspection notices, and authority to occupy. The [Text receipt](text.md) identifies the March 22, 2024 Chapter 363 consolidation. Its PDF fingerprint was reproduced. This review supplies expected behaviour for a Lean implementation. Implementation conformance and Lean execution remain pending.

## Source versions

| Source | Version used |
| --- | --- |
| Chapter 363 | March 22, 2024 consolidation, SHA-256 `fbbda23a3d65f9790de746f880dbe1449984b5287f2606a1de790b7d6eedfb1c`. [Official PDF](https://www.toronto.ca/legdocs/municode/1184_363.pdf) |
| Chapter 441 Appendix C | September 1, 2026 consolidation, Schedule 8 starts on PDF page 32. SHA-256 `89aaf755a4c66eb71b7ddf9cb6fe7ba91fb369459d0f5c3fdd21b6d74e62205f`. [Official PDF](https://www.toronto.ca/legdocs/municode/1184_441-c.pdf#page=32) |
| Ontario Building Code | 2024 Code under O. Reg. 163/24 with Ontario Amendments dated October 1, 2026. The Division C Part 1 HTML was checked at SHA-256 `414d0123a26781724bdd4aa94280e7b3bfe68ffff7117318f3f0f7332a1b2d0b`. [Adopting regulation](https://www.ontario.ca/laws/regulation/240163) · [Division C, Part 1](https://www.ontario.ca/document/2024-building-code-compendium/part-1-general-0) |

The rules below use the main body of Chapter 363 and assume the current Ontario Code applies to the project. Chapter 363 § 363-2.3 routes qualifying older zoning submissions to Schedule B. O. Reg. 163/24 § 2 separately preserves the former provincial code for qualifying permits or plans, subject to its construction-start condition. Determine the applicable versions before using these rules for a historical file. [Chapter 363, page 9](https://www.toronto.ca/legdocs/municode/1184_363.pdf#page=9) · [O. Reg. 163/24, § 2](https://www.ontario.ca/laws/regulation/240163)

## Permit classes and application routes

| Anchor | Expected behaviour |
| --- | --- |
| §§ 363-1.1, 3.1 | The definition of permit includes authority to construct, demolish, change use and occupy all or part of a building. Section 3.1 delegates classes and corresponding fees for construction, demolition and change of use to Chapter 441. Schedule 8 uses service rows and includes occupancy groups A through F, demolition and authority-to-occupy services. Preserve the distinction between an occupancy group, its applicable service row, and the type of authority being requested. |
| § 363-3.6 | A partial construction application may be made once the Chief Building Official accepts the original construction application. Review uses the original plans and specifications, with further documentation if required. The permit authorizes only work within the approved plans. Approval of the rest remains a separate decision. |
| § 363-3.7 | A conditional application meets § 363-3.3B as applicable, states the owner's reasons for expecting unreasonable delay, identifies outstanding approvals and their timing, and is subject to the statutory agreement. The Chief Building Official may issue after the conditions in § 363-3.7A and Building Code Act s. 8(3)–(5) are satisfied, subject to the applicable compliance requirements. Model eligibility and actual exercise of discretion separately. The issued permit authorizes only approved work. |
| § 363-3.8 | For a change-of-use application made under Act s. 10(1), check § 363-3.3B or C as applicable, affected space, current and proposed occupancies of all parts, plans and specifications sufficient for code review and information required by the Chief Building Official. The trigger under the Act is an increase in hazard as determined under the Code, even when construction is absent. |

[Chapter 363, pages 5, 9 and 14–15](https://www.toronto.ca/legdocs/municode/1184_363.pdf#page=14) · [Chapter 441, Appendix C, Schedule 8](https://www.toronto.ca/legdocs/municode/1184_441-c.pdf#page=32) · [Building Code Act, ss. 8 and 10](https://www.ontario.ca/laws/statute/92b23)

## Readiness for inspection

- Section 363-3.14A adds four Toronto notice stages to the baseline in Act s. 10.2 and Code Division C Article 1.3.5.1. Under the pinned Code, the additional clauses are (a) start of building construction, (d) substantial completion of interior finishes, (g) substantial completion of site grading, and (j) completion of a building requiring an occupancy permit under Article 1.3.3.4, 1.3.3.5, 1.3.3.7 or 1.3.3.8. Preserve the qualifying permit condition for (j). [Chapter 363, page 18](https://www.toronto.ca/legdocs/municode/1184_363.pdf#page=18) · [Code Article 1.3.5.2](https://www.ontario.ca/document/2024-building-code-compendium/part-1-general-0)
- Under § 363-3.14B, route notices to the Chief Building Official by a method that official specifies and the City posts. The City publishes online and phone instructions. Track required, given and inspected as distinct facts. The provincial inspection deadline under Article 1.3.5.3 runs from receipt for the specified baseline notices and has exceptions and day-counting rules. Chapter 363 sets no 48-hour advance booking deadline. The workshop boundary is traceable to an older City guide. [Current booking instructions](https://www.toronto.ca/services-payments/building-construction/building-permit/after-you-apply-for-a-building-permit/building-inspections/request-a-building-inspection/) · [Older City guide, page 22](https://www.toronto.ca/wp-content/uploads/2017/11/9273-Building-Permit-Guide-WEB.pdf#page=22)

## Occupancy

Act s. 11 governs newly erected or installed buildings, subject to authorizations under the Code. Apply the appropriate branch of Code Division C Subsection 1.3.3. For the general unfinished-building branch under Article 1.3.3.1, an issued permit must cover the part to be occupied and satisfy the applicable conditions, including the construction, life-safety and servicing requirements in Sentence (3) and any applicable agency certificate and environmental requirement. Sentence (1) preserves the residential route in 1.3.3.2.(1). Sentence (2) excludes the specialized routes in 1.3.3.4, 1.3.3.5, 1.3.3.7 and 1.3.3.8. Keep applicability and satisfaction of each provincial branch explicit. [Building Code Act, s. 11](https://www.ontario.ca/laws/statute/92b23) · [Code Subsection 1.3.3](https://www.ontario.ca/document/2024-building-code-compendium/part-1-general-0)

Toronto's general Authority to Occupy guide calls for consultation with the inspector and filing at least ten business days before the proposed occupancy. Keep this administrative lead time, the Code readiness conditions, the issuing decision and final permit closure as separate checks. [Toronto Authority to Occupy guide](https://www.toronto.ca/services-payments/building-construction/building-permit/before-you-apply-for-a-building-permit/building-permit-application-guides/guides-for-other-buildings/partial-occupancy-of-an-unfinished-building-authority-to-occupy/) · [Toronto permit closure guidance](https://www.toronto.ca/services-payments/building-construction/building-permit/after-you-apply-for-a-building-permit/building-inspections/closing-building-permits/)

## Checks for the implementation revision

| Input | Expected reading |
| --- | --- |
| Original construction application accepted, partial permit issued, work outside approved plans | Work outside the approved plans requires separate authority. |
| Conditional application satisfies local and provincial preconditions | The Chief Building Official may issue. An issued permit is a separate fact. |
| Site grading substantially complete | Toronto's additional readiness notice applies. |
| Building complete, none of the permit articles listed in clause (j) applies | No additional notice under clause (j). Evaluate baseline stages independently. |
| General unfinished-building route, application filed on time but occupancy permit still pending | No authority to occupy under Article 1.3.3.1.(1). |
| Permit covers one unfinished portion, proposed occupation includes another portion | The permit supplies authority only for the covered area. |
