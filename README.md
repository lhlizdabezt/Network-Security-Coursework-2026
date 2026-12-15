# Network Security Coursework

![Cisco Packet Tracer network security coursework](assets/course-hero.svg)

These four Cisco Packet Tracer labs cover management access, centralized authentication, traffic filtering, and VLAN security. I documented the first lab in a [report](labs/01-secure-passwords-ssh/report.pdf) with screenshots from the simulator. The other three activities are available for inspection. Their completion scores are unverified.

[Checksums](docs/SHA256SUMS.txt) / [Latest release](https://github.com/lhlizdabezt/Network-Security-Coursework-2026/releases/latest) / [Build history](https://github.com/lhlizdabezt/Network-Security-Coursework-2026/actions/workflows/verify.yml)

## Lab files

| Lab notes | Packet Tracer | What to review |
|---|---|---|
| [1. SSH and device access](labs/01-secure-passwords-ssh/README.md) | [Activity](labs/01-secure-passwords-ssh/Lab01-Secure-Passwords-and-SSH-Luong-Hai-Long.pka) | Inspect the router and switch settings in the [26-page report](labs/01-secure-passwords-ssh/report.pdf). |
| [2. Centralized authentication](labs/02-server-based-aaa/README.md) | [Activity](labs/02-server-based-aaa/Lab02-TACACS-and-RADIUS-Luong-Hai-Long-22207056.pka) | Compare how the activity uses TACACS+ and RADIUS. |
| [3. IP access control lists](labs/03-ip-acl-attack-mitigation/README.md) | [Activity](labs/03-ip-acl-attack-mitigation/Lab03-IP-ACL-Attack-Mitigation-Luong-Hai-Long-22207056.pka) | Review the traffic policy and the corresponding permitted and denied flows. |
| [4. Layer 2 and VLAN security](labs/04-layer-2-vlan-security/README.md) | [Activity](labs/04-layer-2-vlan-security/Lab04-Layer-2-VLAN-Security-Luong-Hai-Long-22207056.pka) | Check the switch settings in Packet Tracer. The two source copies have the same hash. |

## Lab 1 results

<table>
  <tr>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/topology-console.png" alt="Packet Tracer topology and console"><br><sub>Lab 1 topology and router console.</sub></td>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/assessment-rta.png" alt="Router hardening assessment"><br><sub>Router settings evaluated in the activity.</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/assessment-sw1-security.png" alt="Switch security assessment"><br><sub>Switch management and port security.</sub></td>
    <td width="50%"><img src="labs/01-secure-passwords-ssh/assets/completion.png" alt="Packet Tracer completion state"><br><sub>Recorded Lab 1 result in Packet Tracer.</sub></td>
  </tr>
</table>

## Inspect a lab

1. Open the lab notes and download the corresponding activity. Each lab lists the file size and SHA-256 digest.
2. Check the file with `Get-FileHash -Algorithm SHA256 -LiteralPath <path>` in PowerShell. Compare the digest with the lab notes.
3. Work on a copy in Cisco Packet Tracer. Compare the topology, assessment items, and saved state with the report or notes. Keep any sample passwords inside the simulation.

## Final-review guides

| Guide | Scope | PDF | Source |
|---|---:|---|---|
| Primary | 97 questions, 417 choices, 131 answer references | [Final Review Guide](final-review/primary/Network-Security-Final-Review-Guide.pdf) | [Typst project](final-review/primary) |
| Supplemental | 230 questions, 979 choices, 323 answer rows, 31 figures | [Supplemental Review Guide](final-review/supplemental/Network-Security-Supplemental-Review-Guide.pdf) | [Typst project](final-review/supplemental) |

<table>
  <tr>
    <td width="50%"><img src="assets/final-review/primary-cover.png" alt="Primary Network Security final review guide cover"><br><sub>Primary guide with 97 review questions.</sub></td>
    <td width="50%"><img src="assets/final-review/supplemental-cover.png" alt="Supplemental Network Security review guide cover"><br><sub>Supplemental guide with 31 figures.</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="assets/final-review/primary-acl.png" alt="ACL command review page"><br><sub>ACL command items keep addresses and Cisco IOS syntax intact.</sub></td>
    <td width="50%"><img src="assets/final-review/supplemental-vpn.png" alt="VPN topology review page"><br><sub>VPN review with the associated source figure.</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="assets/final-review/supplemental-acl.png" alt="ACL topology review page"><br><sub>ACL topology and filtering decisions presented together.</sub></td>
    <td width="50%"><img src="assets/final-review/supplemental-access-control.png" alt="Access control command review page"><br><sub>Access control exercise with command output.</sub></td>
  </tr>
</table>

## Rebuild and verify

Install PowerShell, Typst and typstyle 0.15 or newer, and Python with PyMuPDF. Run the following command from the repository root.

```powershell
pwsh -NoProfile -File scripts/verify.ps1
```

The [verification script](scripts/verify.ps1) rebuilds the lab report and two study guides. The [Python checks](scripts/verify_repository.py) compare all four activity hashes, reconcile the question counts, and check page geometry, selectable text, and local Markdown links.

## Frequently asked questions

**Do matching hashes confirm a lab score?** A hash identifies the exact file. The [Lab 4 notes](labs/04-layer-2-vlan-security/README.md) explain why its two matching source copies cannot establish completion.

**Where can I find the original publication checks?** The [v1.1.0 record](docs/release-qa-v1.1.0.json) lists the PDF sizes, page counts, and checksums for the original build. Later builds can produce different binary hashes.

**How should I use the guides?** Read the course instructions first. These are study aids for simulated networks. The [publication manifest](docs/publication-manifest.md) and [academic integrity policy](ACADEMIC_INTEGRITY.md) describe the sources and reuse limits.

[Luong Hai Long](https://github.com/lhlizdabezt) / [LinkedIn](https://www.linkedin.com/in/lhlizdabezt)
