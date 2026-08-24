<div align="center">
  <img src="assets/course-hero.svg" width="100%" alt="Network Security Coursework 2026">
</div>

<div align="center">
  <a href="https://github.com/lhlizdabezt/Network-Security-Coursework-2026/releases/latest"><img alt="Release" src="https://img.shields.io/github/v/release/lhlizdabezt/Network-Security-Coursework-2026?style=flat-square&color=0b5d7a"></a>
  <a href="https://github.com/lhlizdabezt/Network-Security-Coursework-2026/actions/workflows/verify.yml"><img alt="Verification" src="https://img.shields.io/github/actions/workflow/status/lhlizdabezt/Network-Security-Coursework-2026/verify.yml?branch=main&style=flat-square&label=verification"></a>
  <img alt="Packet Tracer activities" src="https://img.shields.io/badge/Packet%20Tracer-4%20activities-17324d?style=flat-square">
  <img alt="Documentation language" src="https://img.shields.io/badge/documentation-English%20US-b98a2e?style=flat-square">
</div>

# Network Security Coursework 2026

An evidence-bound academic portfolio for Network Security at the University of Science, Vietnam National University Ho Chi Minh City. The repository now includes four Cisco Packet Tracer assessment files, a reproducible secure-management report, and two source-checked final-review guides.

**Student:** Luong Hai Long, 22207056<br>
**Program:** Electronics and Telecommunications Engineering<br>
**Faculty:** Faculty of Electronics and Telecommunications<br>
**Course section:** 22DTV_CLC1<br>
**Laboratory lecturer:** Dr. Nguyen Minh Tri

## Portfolio evidence

| Area | Artifact | Evidence boundary |
|---|---|---|
| Management-plane hardening | Secure passwords and SSH activity, Typst report, CLI captures, and assessment images | Completion is documented inside the report and retained screenshots. |
| Centralized AAA | TACACS+ and RADIUS Packet Tracer submission | Binary submission is included; device state must be reviewed in Packet Tracer. |
| Traffic filtering | IP ACL attack-mitigation Packet Tracer submission | Binary submission is included; allowed and denied traffic must be tested in the simulator. |
| Layer 2 security | VLAN security Packet Tracer submission | The labelled source matches an unlabelled local duplicate, so completion is not inferred from its name. |
| Final review | Primary and supplemental Typst/PDF guides with reconciled source counts | Questions and answers remain tied to supplied study data; the guides are not official Cisco documentation. |
| Cryptanalysis | Constrained Vigenere domain glossary | Terminology and validity conditions only; no production-security claim. |

Packet Tracer is a teaching simulator. Nothing in this repository establishes production readiness, physical-device validation, or compliance with an organizational security standard.

## Cisco Packet Tracer assessment set

| Lab | Topic | Activity file | Integrity record |
|---:|---|---|---|
| 1 | Configure Secure Passwords and SSH | [Open activity](labs/01-secure-passwords-ssh/Lab01-Secure-Passwords-and-SSH-Luong-Hai-Long.pka) | 775,346 bytes; SHA-256 `0C6F15B7...C70A0` |
| 2 | Configure Server-Based Authentication with TACACS+ and RADIUS | [Open activity](labs/02-server-based-aaa/Lab02-TACACS-and-RADIUS-Luong-Hai-Long-22207056.pka) | 477,595 bytes; SHA-256 `F0083636...0E01` |
| 3 | Configure IP ACLs to Mitigate Attacks | [Open activity](labs/03-ip-acl-attack-mitigation/Lab03-IP-ACL-Attack-Mitigation-Luong-Hai-Long-22207056.pka) | 422,904 bytes; SHA-256 `34893911...A4DD` |
| 4 | Layer 2 VLAN Security | [Open activity](labs/04-layer-2-vlan-security/Lab04-Layer-2-VLAN-Security-Luong-Hai-Long-22207056.pka) | 676,549 bytes; SHA-256 `C3FF4E83...F8AD` |

Detailed hashes, source-state decisions, and verification limits are recorded in each lab README and [the audited artifact inventory](docs/artifact-inventory.md).

## Laboratory evidence gallery

<table>
  <tr>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/topology-console.png" alt="Packet Tracer topology and console"><br><sub>Topology and console access used for baseline configuration.</sub></td>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/assessment-rta.png" alt="Router hardening assessment"><br><sub>Router hardening requirements captured from the activity assessment.</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/assessment-sw1-security.png" alt="Switch security assessment"><br><sub>Switch management and port-security evidence.</sub></td>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/completion.png" alt="Packet Tracer completion state"><br><sub>Recorded completion state for the secure-management activity.</sub></td>
  </tr>
</table>

## Final-review guides

| Guide | Scope | PDF | Source |
|---|---:|---|---|
| Primary | 97 questions, 417 choices, 131 answer references | [Final Review Guide](final-review/primary/Network-Security-Final-Review-Guide.pdf) | [Typst project](final-review/primary) |
| Supplemental | 230 questions, 979 choices, 323 answer rows, 31 figures | [Supplemental Review Guide](final-review/supplemental/Network-Security-Supplemental-Review-Guide.pdf) | [Typst project](final-review/supplemental) |

<table>
  <tr>
    <td width="50%"><img src="assets/final-review/primary-cover.png" alt="Primary Network Security final review guide cover"><br><sub>Primary source-bound review guide.</sub></td>
    <td width="50%"><img src="assets/final-review/supplemental-cover.png" alt="Supplemental Network Security review guide cover"><br><sub>Supplemental review guide with source figures.</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="assets/final-review/primary-acl.png" alt="ACL command review page"><br><sub>ACL command items keep addresses and Cisco IOS syntax intact.</sub></td>
    <td width="50%"><img src="assets/final-review/supplemental-vpn.png" alt="VPN topology review page"><br><sub>VPN review with the associated source figure.</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="assets/final-review/supplemental-acl.png" alt="ACL topology review page"><br><sub>ACL topology and filtering decisions presented together.</sub></td>
    <td width="50%"><img src="assets/final-review/supplemental-access-control.png" alt="Access control command review page"><br><sub>Command output and answer evidence remain readable at page width.</sub></td>
  </tr>
</table>

## Use the activity files

1. Install Cisco Packet Tracer through an authorized Cisco Networking Academy or institutional account.
2. Download the required `.pka` file or use the matching asset from the latest release.
3. Verify its SHA-256 hash with `Get-FileHash <file> -Algorithm SHA256`.
4. Open the file in Packet Tracer and review the activity instructions, topology, and assessment items.
5. Validate configuration state with the required Cisco IOS `show` commands and end-to-end traffic tests.
6. Save a new working copy before making changes so the published evidence remains reproducible.

Simulation credentials and shared secrets are training values. Do not reuse them on a real device or online account.

## Repository map

    .
    |-- labs/
    |   |-- 01-secure-passwords-ssh/       # PKA, report, source, and evidence
    |   |-- 02-server-based-aaa/           # TACACS+ and RADIUS PKA
    |   |-- 03-ip-acl-attack-mitigation/   # ACL mitigation PKA
    |   +-- 04-layer-2-vlan-security/      # Layer 2 VLAN security PKA
    |-- final-review/
    |   |-- primary/                       # 97-question Typst/PDF guide
    |   +-- supplemental/                  # 230-question guide and 31 figures
    |-- cryptanalysis/vigenere/            # English domain glossary
    |-- assets/                            # Self-hosted repository visuals
    |-- docs/                              # QA, inventory, and publication records
    |-- scripts/verify.ps1                 # Local build and integrity checks
    +-- .github/workflows/verify.yml       # Continuous verification

## Reproduce and verify

Requirements: Typst 0.15 or newer, typstyle 0.15 or newer, PowerShell, and Python with PyMuPDF for PDF inspection.

    pwsh -File scripts/verify.ps1

The verification pipeline formats-checks all Typst sources, rebuilds three PDFs, validates the four expected Packet Tracer hashes, reconciles both guide datasets, checks PDF page geometry and text layers, and rejects caches, archives, logs, raw HTML, or unexpected Packet Tracer files. The latest measured results are in [the v1.1.0 release QA record](docs/release-qa-v1.1.0.json).

## Frequently asked questions

**Are all four requested Packet Tracer assessments included?**

Yes. The repository and the v1.1.0 release contain one canonical file for each requested activity.

**Does a student-labelled filename prove completion?**

No. Lab 1 has report and screenshot evidence. Labs 2-4 are published as binary submissions and should be inspected in Packet Tracer. Lab 4 is explicitly marked because its labelled and unlabelled local copies have the same hash.

**Why are raw Moodle and third-party HTML pages absent?**

They can contain browser state and copyrighted page framing. The public guide projects retain the normalized question data, source figures, Typst source, final PDFs, and QA records needed for study and reproduction.

**Can these configurations be deployed on production equipment?**

Not without a device-specific design and security review. Interface names, supported commands, credential policy, logging, high availability, and threat assumptions vary across platforms and organizations.

## Academic use

The files are published for portfolio review and personal study. Follow current course rules before reusing assessment content. See [Academic Integrity and Evidence Policy](ACADEMIC_INTEGRITY.md) and [Public Publication Manifest](docs/publication-manifest.md).

## Contact

[LinkedIn](https://www.linkedin.com/in/lhlizdabezt) | [GitHub](https://github.com/lhlizdabezt) | [Facebook](https://www.facebook.com/wageseadrake) | [Instagram](https://www.instagram.com/lhlizdabezt) | [YouTube](https://www.youtube.com/@lhlizdabezt) | [TikTok](https://www.tiktok.com/@wageseadrake)

Academic email: [22207056@student.hcmus.edu.vn](mailto:22207056@student.hcmus.edu.vn)<br>
Work email: [luonghailong.work@gmail.com](mailto:luonghailong.work@gmail.com)<br>
Telephone and Zalo: [+84 988 114 708](tel:+84988114708)
