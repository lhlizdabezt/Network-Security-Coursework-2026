<div align="center">
  <img src="assets/course-hero.svg" width="100%" alt="Network Security Coursework 2026">
</div>

<div align="center">
  <a href="https://github.com/lhlizdabezt/Network-Security-Coursework-2026/releases"><img alt="Release" src="https://img.shields.io/github/v/release/lhlizdabezt/Network-Security-Coursework-2026?style=flat-square&color=0b5d7a"></a>
  <a href="https://github.com/lhlizdabezt/Network-Security-Coursework-2026/actions"><img alt="Build" src="https://img.shields.io/github/actions/workflow/status/lhlizdabezt/Network-Security-Coursework-2026/verify.yml?branch=main&style=flat-square&label=build"></a>
  <img alt="Language" src="https://img.shields.io/badge/documentation-English%20US-17324d?style=flat-square">
  <img alt="Student ID" src="https://img.shields.io/badge/student-22207056-b98a2e?style=flat-square">
</div>

# Network Security Coursework 2026

An evidence-bound academic portfolio for the Network Security course at the University of Science, Vietnam National University Ho Chi Minh City. The repository documents a Cisco Packet Tracer management-plane hardening laboratory, a small Vigenere cryptanalysis domain model, and the quality-assurance method used for private revision notes.

**Student:** Luong Hai Long, 22207056<br>
**Program:** Electronics and Telecommunications, Faculty of Electronics and Telecommunications<br>
**Course section:** 22DTV_CLC1<br>
**Laboratory lecturer:** Dr. Nguyen Minh Tri

## Scope and evidence

| Area | Engineering work | Evidence retained here |
|---|---|---|
| Secure management | Device identity, encrypted secrets, local authentication, SSH-only VTY access, login blocking, and unused-port shutdown | Typst source, compiled report, CLI captures, and Packet Tracer assessment captures |
| Verification | Configuration inspection, SSH reachability, interface-state checks, and activity completion | Labeled screenshots and explicit verification tables |
| Cryptanalysis | Domain language for a constrained shared-key Vigenere exercise | English glossary and validity conditions |
| Revision-note QA | Structural checks for two private question-bank exports | Aggregate counts and PDF quality results only |

The repository does not claim production security validation. Packet Tracer is a teaching simulator, and the documented checks are limited to the submitted activity.

## Laboratory evidence

<table>
  <tr>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/topology-console.png" alt="Packet Tracer topology and console"><br><sub>Topology and console access used for baseline configuration.</sub></td>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/assessment-rta.png" alt="Router assessment results"><br><sub>Router hardening requirements recorded by the activity assessment.</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/assessment-sw1-security.png" alt="Switch security assessment"><br><sub>Switch management and port-security evidence.</sub></td>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/completion.png" alt="Packet Tracer completion result"><br><sub>Final completion state retained as submission evidence.</sub></td>
  </tr>
</table>

## Repository map

    .
    |-- labs/01-secure-passwords-ssh/
    |   |-- assets/              # Curated CLI and assessment captures
    |   |-- src/                 # Front matter modules
    |   |-- main.typ             # Report source
    |   |-- config.typ           # Typst components and metadata
    |   |-- references.bib       # Report bibliography
    |   +-- report.pdf           # Reproducible compiled artifact
    |-- cryptanalysis/vigenere/  # English domain glossary
    |-- docs/                    # QA and publication records
    |-- scripts/verify.ps1       # Local build and integrity check
    +-- .github/workflows/       # Continuous verification

## Reproduce the report

Requirements: Typst 0.15 or newer, typstyle 0.15 or newer, and PowerShell 7 or Windows PowerShell 5.1.

    pwsh -File scripts/verify.ps1

The script checks every Typst file, rebuilds the PDF, verifies the expected evidence files, and fails on the first error. To compile only the report:

    cd labs/01-secure-passwords-ssh
    typst compile --root . main.typ report.pdf

## Packet Tracer use

Open the corresponding Cisco Networking Academy activity through an authorized course installation. This public repository intentionally does not redistribute the official activity file, instructions, lecturer slides, or answer banks. The report is useful as a configuration and verification record, not as a substitute for completing the activity.

All credential strings shown in the report belong only to the isolated teaching simulation. They must not be reused on a real device or online account.

## Academic integrity

The work is published as a portfolio artifact after the course exercise. Configuration claims are tied to visible evidence, and unsupported claims have been removed. See [ACADEMIC_INTEGRITY.md](ACADEMIC_INTEGRITY.md) and [docs/publication-manifest.md](docs/publication-manifest.md) for the inclusion boundary.

## Frequently asked questions

**Why is the official Packet Tracer activity absent?**
It is third-party course material. Only the student's report source, derived evidence captures, and limited supporting notes are published.

**Are the quiz questions included?**
No. The public QA note reports counts and validation methods without exposing questions, options, or answer keys.

**Can these configurations be used on production equipment?**
Not without review. Interface names, supported commands, cryptographic capabilities, policy requirements, and threat models differ across devices and organizations.

## Contact

[LinkedIn](https://www.linkedin.com/in/lhlizdabezt) | [GitHub](https://github.com/lhlizdabezt) | [Facebook](https://www.facebook.com/wageseadrake) | [Instagram](https://www.instagram.com/lhlizdabezt) | [YouTube](https://www.youtube.com/@lhlizdabezt) | [TikTok](https://www.tiktok.com/@wageseadrake)

Academic email: [22207056@student.hcmus.edu.vn](mailto:22207056@student.hcmus.edu.vn)<br>
Work email: [luonghailong.work@gmail.com](mailto:luonghailong.work@gmail.com)<br>
Telephone and Zalo: [+84 988 114 708](tel:+84988114708)
