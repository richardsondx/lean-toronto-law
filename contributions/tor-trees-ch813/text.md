# Toronto Municipal Code · Chapter 813 · Trees

**Text scope** — Tree protection zones and permit rules in Chapter 813, Trees: the permit, application, review, refusal, issuance and condition provisions for trees on City streets (Article II) and for private trees (Article III), plus the definitions and enforcement provisions needed to read those rules. The index includes Article I (inspection and removal of infested trees) and Article IV (offences and enforcement) as context. PDF page numbers start at 1.

[Claim #2081](https://github.com/richardsondx/lean-canadian-law/issues/2081) · [Registered block](https://github.com/richardsondx/lean-canadian-law/blob/main/docs/claim-catalog.json) `tor-trees-ch813` · [Task brief](https://github.com/richardsondx/lean-canadian-law-site/blob/dde0d5541f25ddc19a962064c167583417693203/data/building.json)

**Prerequisites and review status** — The Ontario Building Code Toronto blocks and Chapter 363 (block `tor-ch363-building-permits`) are prerequisites. They must be recorded in the central ledger before this claim is eligible. Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) reviews. No independent human approval is asserted.

## Source fingerprint

The City Clerk's English consolidation is dated **September 1, 2026** in the page footers. It contains 28 pages and 4 articles (§§ 813-1 to 813-29, with § 813-8.1 reserved and §§ 813-18.1, 813-18.2 and 813-19.1 added). The SHA-256 covers the entire PDF. [Chapter 813 PDF](https://www.toronto.ca/legdocs/municode/1184_813.pdf) · [Municipal Code index](https://www.toronto.ca/city-government/by-laws-municipal-code/municipal-code/)

`44a50d169bf9d80dcc8f809e7383e8f6c31f4e5fd590b696c512df99aac95ae1`

Article I was adopted 2000-05-11 by By-law No. 310-2000 and Article II on 2000-06-08 by By-law No. 388-2000, per the article histories printed in the chapter. By-law 402-2026 amended many sections across Articles II and III, with an effective date of September 1, 2026 shown in the editor's notes (for example at §§ 813-19, 813-19.1 and 813-20). This consolidation already includes those amendments, which is why the footers read September 1, 2026.

## Provision locations

The table of contents spans PDF pages 1–2. The table locates the provisions used in this task. Titles only; no chapter text is reproduced.

| Provision | PDF page | Subject |
| --- | ---: | --- |
| § 813-1 | 3 | Inspection for pests; removal of infested trees (Article I) |
| § 813-2 | 3 | Right to enter private property (Article I) |
| § 813-3 | 3–5 | Definitions (Article II, trees on City streets) |
| §§ 813-4–813-5 | 6 | Authority for planting, care and removal; powers and duties of Executive Director |
| § 813-6 | 8 | Compliance, permit required; approval required; prohibited activities |
| § 813-7 | 9 | Applications; form and content; application fees |
| § 813-8 | 10 | Review of applications; criteria |
| §§ 813-8.1–813-10 | 11 | Reserved section; permit refusal; permit conditions |
| § 813-11 | 13–15 | Definitions (Article III, private tree protection) |
| § 813-12 | 16 | Permit required (private trees) |
| § 813-13 | 17 | Exceptions |
| § 813-14 | 17 | Applications; form and content |
| § 813-15 | 18 | Powers and duties of General Manager |
| § 813-16 | 19 | Review of applications; criteria |
| §§ 813-17–813-18 | 20–21 | Permit refusal; issuance of permits |
| §§ 813-18.1–813-18.2 | 22 | Issuance for healthy trees; additional conditions; notice |
| §§ 813-19–813-19.1 | 23 | Notice; boundary trees notice |
| § 813-20 | 23–24 | Permits to destroy; conditions |
| § 813-21 | 24 | Permits to injure; conditions |
| §§ 813-22–813-24 | 25–26 | Appeals; repeal; conflict |
| §§ 813-25–813-29 | 26–28 | Inspection and entry; remedial action; orders to comply; offences; penalties (Article IV) |

## Scope checks for the next reviewer

- Chapter 813 does not itself print a tree protection zone distance table. The zone distances live in the City's Tree Protection Policy and Specifications for Construction Near Trees, which § 813-11 defines by reference, and which permit conditions in §§ 813-10, 813-15 and 813-21 point to. A Rules extraction of zone sizes must pin that policy document (edition and date) as its own source; do not take zone sizes from the chapter text.
- Tree permit fees are not in this chapter. The chapter's General References point to Chapter 441 for tree permit fees. Use the applicable version of Chapter 441 when extracting any amount. [Chapter 441](https://www.toronto.ca/legdocs/municode/1184_441.pdf)
- Ravine protection is a separate regime. The General References point to Chapter 658, and trees inside a designated ravine area may fall under that chapter rather than this one. A reviewer must check the boundary before treating Chapter 813 as the only tree rule for a lot.
- The chapter's General References also point to Chapter 608 for tree care in parks. Street trees (Article II) and park trees are different routes; keep them separate in any extraction.
- By-law 402-2026 replaced "General Manager" with "Executive Director" in several Article II and III sections effective September 1, 2026, per the editor's notes. Any older consolidation or secondary summary naming the General Manager is stale for those sections; § 813-15 still carries the General Manager title in this consolidation, so check each section on its own.
- Per docs/regional-approval.md, the Toronto Chapter 813 pilots keep their existing files under TorontoLaw/Ch813F with Rules.lean, Logic.lean or Meaning.lean appended. The reviewer must confirm how this Text block relates to that pilot path before any later layer is filed.

## Reproduction

Download the chapter PDF and run `shasum -a 256 1184_813.pdf`. Use `pdftotext -layout -f N -l N 1184_813.pdf -` with a page number from the index to locate the heading and check the printed date. The fingerprint pins Chapter 813 only. The Tree Protection Policy, Chapter 441 and Chapter 658 are separate sources for a Rules review.
