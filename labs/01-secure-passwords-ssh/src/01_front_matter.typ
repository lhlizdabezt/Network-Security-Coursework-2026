#import "../config.typ": (
  cell, cellhead, centered_title, meta, outline_entry, tbl,
)

#let declaration_page() = [
  #outline_entry([Declaration of Academic Integrity])
  #centered_title([DECLARATION OF ACADEMIC INTEGRITY])
  I declare that this report truthfully presents the configuration work, observations, and verification evidence for the Cisco Packet Tracer activity "Configure Secure Passwords and SSH". The commands and analysis are written from the completed laboratory activity and the accompanying screenshots. External learning materials and software references are cited in the reference section.

  This report is prepared for learning and technical documentation. It does not claim production-grade network security deployment; it documents the required Packet Tracer configuration tasks, explains the security rationale, and records the final validation status shown by the activity assessment.

  #v(1.0cm)
  #align(right)[
    #block(width: 5.8cm)[
      #align(center)[#text(12pt, style: "italic")[Student]]
      #v(1.2cm)
      #align(center)[#text(12.5pt, weight: "bold")[#meta.student_name]]
      #align(center)[#text(12pt)[#meta.student_id]]
    ]
  ]
  #pagebreak()
]

#let abstract_en_page() = [
  #outline_entry([Abstract])
  #centered_title([ABSTRACT])
  This report documents the Cisco Packet Tracer activity "Configure Secure Passwords and SSH" for a small three-device network consisting of one router, one switch, and one PC. The main objective is to prepare the router and switch for deployment by applying baseline security hardening: correct IP addressing, encrypted local credentials, SSH-only remote administration, login attack throttling, VTY authentication through local user profiles, and shutdown of unused switch ports.

  The implementation configures PCA with the required host address and default gateway, configures RTA on interface GigabitEthernet0/0/0, and configures SW1 through VLAN 1 with the correct management IP address and default gateway. The router receives password encryption, minimum password length enforcement, an enable secret, DNS lookup suppression, domain name `netsec.com`, a local administrative user, 1024-bit RSA keys, login blocking after repeated failures, and SSH-only VTY access. The switch receives the corresponding security settings and additionally has all unused access ports administratively disabled.

  Final validation is based on Packet Tracer assessment evidence. The completed activity reports successful completion, and the detailed assessment items show correct status for PCA addressing, RTA interface and security configuration, SW1 management VLAN, switch port shutdown, SSH/VTY settings, and startup configuration.

  #pagebreak()
]

#let abbreviations_page() = [
  #outline_entry([List of Abbreviations])
  #centered_title([LIST OF ABBREVIATIONS])
  #tbl(
    table(
      columns: (3.0cm, 1fr),
      inset: 5pt,
      stroke: 0.45pt,
      [#cellhead[Abbreviation]], [#cellhead[Meaning]],
      [CLI], [Command-Line Interface],
      [DNS], [Domain Name System],
      [IOS], [Internetwork Operating System],
      [IP], [Internet Protocol],
      [LAN], [Local Area Network],
      [NVRAM], [Non-Volatile Random-Access Memory],
      [RSA], [Rivest-Shamir-Adleman public-key cryptosystem],
      [SSH], [Secure Shell],
      [VTY], [Virtual Teletype terminal line],
      [VLAN], [Virtual Local Area Network],
    ),
    [Abbreviations used in this laboratory report],
  )
  #pagebreak()
]
