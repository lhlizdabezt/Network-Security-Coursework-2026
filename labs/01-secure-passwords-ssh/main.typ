#import "config.typ": (
  callout, cell, cellhead, centered_title, compact, meta, noindent,
  outline_entry, page_footer, photo, tbl, two_photos,
)
#import "src/00_cover.typ": cover_pages
#import "src/01_front_matter.typ": (
  abbreviations_page, abstract_en_page, declaration_page,
)

#set document(title: meta.title_en, author: meta.student_name)

#set page(
  paper: "a4",
  margin: (top: 2cm, bottom: 2cm, left: 2.5cm, right: 2cm),
)

#set text(
  font: "Times New Roman",
  size: 13pt,
  lang: "en",
  top-edge: 0.8em,
  bottom-edge: -0.2em,
)
#set par(justify: true, leading: 0.86em, first-line-indent: (
  amount: 1.25cm,
  all: true,
))
#set heading(numbering: "1.1.1")
#set figure(numbering: "1")
#set figure.caption(separator: [: ])

#show link: set text(fill: rgb("#0033cc"))
#show link: underline
#show raw.where(block: false): box.with(
  fill: luma(240),
  stroke: rgb("#e2e4e8"),
  inset: (x: 3pt, y: 1pt),
  outset: (y: 2pt),
  radius: 2pt,
)

#show figure.caption: c => [
  #set par(first-line-indent: 0pt, justify: true)
  #text(weight: "bold")[#c.supplement #c.counter.display(c.numbering)]
  #c.separator#c.body
  #v(0.25cm)
]

#show heading.where(level: 1): it => [
  #pagebreak(weak: true)
  #v(0.05cm)
  #align(center)[#text(
    16pt,
    weight: "bold",
  )[CHAPTER #counter(heading).display()]]
  #v(0.10cm)
  #align(center)[#text(15pt, weight: "bold")[#upper(it.body)]]
  #v(0.12cm)
  #align(center)[#rect(width: 7.0cm, height: 0.65pt, fill: black)]
  #v(0.20cm)
]

#show heading.where(level: 2): it => block(width: 100%, breakable: true, [
  #set par(first-line-indent: 0pt, justify: false)
  #v(0.10cm)
  #text(13.5pt, weight: "bold")[#counter(heading).display(). #it.body]
  #v(0.05cm)
])

#show heading.where(level: 3): it => block(width: 100%, breakable: true, [
  #set par(first-line-indent: 0pt, justify: false)
  #text(
    13pt,
    weight: "bold",
    style: "italic",
  )[#counter(heading).display(). #it.body]
])

#cover_pages()

#set page(numbering: "i", footer: page_footer)
#counter(page).update(1)

#declaration_page()
#abstract_en_page()

#outline_entry([Table of Contents])
#centered_title([TABLE OF CONTENTS])
#outline(title: none, depth: 3)
#pagebreak()

#abbreviations_page()

#outline_entry([List of Figures])
#centered_title([LIST OF FIGURES])
#outline(title: none, target: figure.where(kind: image))
#pagebreak()

#outline_entry([List of Tables])
#centered_title([LIST OF TABLES])
#outline(title: none, target: figure.where(kind: table))
#pagebreak()

#set page(numbering: "1", footer: page_footer)
#counter(page).update(1)
#counter(heading).update(0)

= Introduction

== Laboratory Context

This report presents the completed Packet Tracer activity "Configure Secure Passwords and SSH" in the Networking Security course. The activity uses a compact topology with one PC, one router, and one Layer 2 switch. Although the topology is small, the task is representative of an important operational habit in network administration: a device should not be placed into service with default names, plaintext passwords, unrestricted remote login, or unused open switch ports.

The laboratory is not a broad survey of network security. Its scope is narrower and more practical: configure baseline hardening on the router RTA and the switch SW1, verify that management access works over SSH, and confirm that Packet Tracer marks each required item as correct. The implementation therefore focuses on commands that directly affect device identity, management-plane access, password handling, login protection, and interface state.

#photo(
  "assets/activity-overview.png",
  [Packet Tracer activity workspace and CLI context used during the lab],
  width: 100%,
)

== Objectives

The main objectives are:

- Assign the required IPv4 addressing to PCA, RTA, and SW1.
- Configure the router hostname, interface address, and interface state.
- Apply password hardening on RTA and SW1, including password encryption, minimum password length, and enable secret.
- Configure a local user account and enable SSH by setting the domain name and generating RSA keys.
- Restrict VTY lines to SSH and local login authentication.
- Apply login blocking on RTA after repeated failed attempts.
- Configure SW1 VLAN 1 management addressing and the default gateway.
- Shut down all unused switch ports except FastEthernet0/1 and GigabitEthernet0/1.
- Save the running configuration to startup configuration.
- Verify the final result using the Packet Tracer assessment window.

== Addressing Plan

#tbl(
  table(
    columns: (2.2cm, 3.0cm, 3.4cm, 3.7cm, 3.4cm),
    inset: 5pt,
    stroke: 0.45pt,
    [#cellhead[Device]],
    [#cellhead[Interface]],
    [#cellhead[IP Address]],
    [#cellhead[Subnet Mask]],
    [#cellhead[Default Gateway]],

    [RTA], [G0/0/0], [172.16.1.1], [255.255.255.0], [N/A],
    [PCA], [NIC], [172.16.1.10], [255.255.255.0], [172.16.1.1],
    [SW1], [VLAN 1], [172.16.1.2], [255.255.255.0], [172.16.1.1],
  ),
  [Addressing table used in the Packet Tracer activity],
)

The addressing design places all management and host interfaces in the same /24 network. RTA at `172.16.1.1` acts as the default gateway. PCA uses `172.16.1.10`, while SW1 uses VLAN 1 address `172.16.1.2` for management access. This simple addressing plan is suitable for the lab because the activity evaluates security configuration rather than routing complexity.

#photo(
  "assets/topology-console.png",
  [Final physical/logical context with PCA connected to SW1 through the console cable during switch configuration],
  width: 70%,
)

== Requirement Coverage

#tbl(
  table(
    columns: (1.6cm, 5.3cm, 5.5cm, 2.2cm),
    inset: 4.5pt,
    stroke: 0.45pt,
    [#cellhead[Part]],
    [#cellhead[Requirement]],
    [#cellhead[Configuration Evidence]],
    [#cellhead[Status]],

    [1],
    [PCA IPv4 address and gateway],
    [PCA NIC configured with `172.16.1.10/24` and gateway `172.16.1.1`],
    [Completed],

    [1],
    [RTA basic security and SSH],
    [Hostname, interface address, password policies, domain name, RSA key, local user, VTY SSH, login blocking],
    [Completed],

    [1],
    [SSH connection to RTA],
    [PCA command prompt used `ssh -l longhai 172.16.1.1`],
    [Completed],

    [2],
    [SW1 management address],
    [VLAN 1 configured as `172.16.1.2/24` with default gateway `172.16.1.1`],
    [Completed],

    [2],
    [Unused switch ports],
    [FastEthernet0/2-24 and GigabitEthernet0/2 administratively shut down],
    [Completed],

    [2],
    [SW1 SSH and VTY hardening],
    [Local user, domain name, RSA key, VTY login local, SSH-only transport, timeout],
    [Completed],

    [2],
    [Save configurations],
    [`copy running-config startup-config` executed on RTA and SW1],
    [Completed],
  ),
  [Coverage of Packet Tracer requirements],
)

= Technical Background

== Baseline Device Hardening

Baseline hardening reduces exposure before a network device is connected to a production network. In this lab, baseline hardening includes changing default hostnames, suppressing DNS lookup in the CLI, using encrypted secrets, enforcing a minimum password length, storing local credentials in encrypted form, and saving the final configuration to NVRAM. These steps are simple, but they prevent several common operational weaknesses.

Plaintext passwords are a direct risk because they can be read from configuration output. The command `service password-encryption` applies reversible encryption to plaintext line passwords, while `enable secret` stores the privileged EXEC password as a stronger secret. The lab also requires `security passwords min-length 10`, which prevents weak short passwords from being accepted.

== SSH Management Access

Secure Shell (SSH) is used for encrypted remote CLI access. SSH requires three major configuration elements on Cisco IOS-style devices: a hostname, a domain name, and RSA keys. The hostname and domain name are used to form the key name, while RSA keys enable the cryptographic mechanism required by SSH. In this activity, the domain name must be exactly `netsec.com`, and the RSA modulus size must be `1024` bits to satisfy Packet Tracer scoring.

VTY lines define remote terminal access. The command `transport input ssh` prevents Telnet login on the VTY lines and accepts SSH only. The command `login local` tells the device to authenticate VTY sessions against locally configured usernames. The `exec-timeout 6` command closes idle VTY sessions after six minutes, limiting unattended remote sessions.

== Login Blocking

The router configuration includes:

```cisco
login block-for 180 attempts 4 within 120
```

This setting blocks login attempts for 180 seconds if four failed attempts occur within a 120-second period. It is a basic brute-force mitigation control. The switch portion of the activity asks for corresponding security measures but does not require this specific login blocking command in the assessment evidence.

== Unused Switch Ports

Unused access ports should not remain active because an attacker or unauthorized user could connect to an open wall jack or switch port. In this topology, FastEthernet0/1 and GigabitEthernet0/1 are used. Therefore, FastEthernet0/2 through FastEthernet0/24 and GigabitEthernet0/2 must be administratively shut down. Packet Tracer checks the port status individually, so this requirement must be completed carefully.

= Implementation

== PCA Configuration

PCA was configured through the Desktop IP Configuration tool. The address was set to `172.16.1.10`, the subnet mask to `255.255.255.0`, and the default gateway to `172.16.1.1`. This allowed PCA to reach RTA and SW1 management addresses in the same subnet.

#photo(
  "assets/initial-task.png",
  [The first activity instruction requires PCA addressing before console access],
  width: 78%,
)

== RTA Router Configuration

The router was accessed from PCA through the console terminal. The final configuration applied to RTA is summarized below.

```cisco
enable
configure terminal
hostname RTA
interface gigabitEthernet0/0/0
ip address 172.16.1.1 255.255.255.0
no shutdown
exit
service password-encryption
security passwords min-length 10
enable secret Netsec2026A
no ip domain-lookup
ip domain-name netsec.com
username longhai secret Netsec2026A
crypto key generate rsa
1024
login block-for 180 attempts 4 within 120
line vty 0 4
transport input ssh
login local
exec-timeout 6
exit
end
copy running-config startup-config
```

The router interface `GigabitEthernet0/0/0` was assigned the default gateway address for the LAN and enabled with `no shutdown`. The SSH prerequisites were satisfied by setting the hostname to `RTA`, the domain name to `netsec.com`, and generating 1024-bit RSA keys. The local username `longhai` was used for SSH authentication.

== SSH Test from PCA to RTA

After RTA was configured, SSH access was tested from PCA using:

```text
ssh -l longhai 172.16.1.1
```

This test is important because a configuration can look correct in the CLI but still fail if the VTY lines, username, domain name, or RSA key generation are incomplete. The Packet Tracer evidence shows the PCA command prompt reaching RTA over SSH before further CLI work.

== SW1 Switch Configuration

The switch was configured through the console cable from PCA to SW1. The correct device was confirmed with `show ip interface brief`, which showed FastEthernet0/1 through FastEthernet0/24 and GigabitEthernet0/1 through GigabitEthernet0/2. This check matters because an earlier console session was still attached to the router, which caused switch commands to be rejected and produced overlap errors.

#two_photos(
  "assets/sw1-interface-brief.png",
  "assets/sw1-vlan-config.png",
  [SW1 identification and VLAN 1 management configuration evidence],
  height: 5.3cm,
)

The final SW1 baseline configuration was:

```cisco
enable
configure terminal
hostname SW1
interface vlan 1
ip address 172.16.1.2 255.255.255.0
no shutdown
exit
ip default-gateway 172.16.1.1
service password-encryption
enable secret Netsec2026A
no ip domain-lookup
ip domain-name netsec.com
username longhai secret Netsec2026A
crypto key generate rsa
1024
line vty 0 15
transport input ssh
login local
exec-timeout 6
exit
end
copy running-config startup-config
```

The VLAN 1 interface provides management access to the switch. The default gateway is necessary because a Layer 2 switch does not route traffic by itself; if a management host were outside the local subnet, SW1 would need `172.16.1.1` as its gateway.

== Shutdown of Unused Ports

The activity requires all switch ports except FastEthernet0/1 and GigabitEthernet0/1 to be disabled. The final accepted command sequence was:

```cisco
configure terminal
interface range fastEthernet0/2 - 24
shutdown
exit
interface gigabitEthernet0/2
shutdown
exit
end
copy running-config startup-config
```

#two_photos(
  "assets/sw1-port-shutdown.png",
  "assets/sw1-vty-ssh.png",
  [SW1 hardening evidence: unused port shutdown and SSH-only VTY configuration],
  height: 5.1cm,
)

Packet Tracer displayed link change messages confirming that the unused FastEthernet ports and GigabitEthernet0/2 changed state to administratively down. This evidence directly matches the assessment items for SW1 port status.

== Troubleshooting Notes

Two practical issues occurred during the lab. First, Packet Tracer terminal paste behavior was inconsistent; therefore, commands were entered in smaller blocks. Second, the console cable initially remained connected to RTA while the prompt had been renamed to `SW1`. This produced misleading command prompts and errors such as an overlap with `GigabitEthernet0/0`. The issue was resolved by verifying the interface list and reconnecting the console cable from `PCA RS232` to `SW1 Console`.

#callout([Operational lesson], [
  In Cisco-style CLI work, the prompt alone is not always enough evidence of the physical device being configured, because a hostname can be changed. A quick `show ip interface brief` check is a reliable way to confirm whether the session is on the router or on the switch.
])

= Verification and Result Analysis

== Packet Tracer Assessment Result

The final Packet Tracer result shows that the activity was successfully completed. The result screen confirms that the "Configure Secure Passwords and SSH" activity was completed, and the detailed assessment entries show correct status across PCA, RTA, and SW1.

#photo(
  "assets/completion.png",
  [Packet Tracer final completion message],
  width: 100%,
)

== RTA Verification

The RTA assessment confirms correct status for DNS lookup suppression, enable secret, hostname, domain name, login blocking, interface address, interface status, subnet mask, RSA modulus bits, minimum password length, password encryption, startup configuration, username, and VTY line settings.

#photo(
  "assets/assessment-rta.png",
  [RTA assessment items showing correct security, interface, login, and VTY configuration],
  width: 82%,
)

The result indicates that RTA satisfies both connectivity and management-plane security requirements. The `login block-for` setting is especially important in the router assessment because the rubric explicitly checks attempts, duration, enabled state, and period.

== SW1 Verification

SW1 verification has three major groups: management reachability, unused port shutdown, and SSH/VTY security. The screenshots show that VLAN 1 has the correct address and subnet mask, the correct default gateway is present, and the switch security settings are accepted.

#two_photos(
  "assets/assessment-sw1-ports.png",
  "assets/assessment-sw1-security.png",
  [SW1 assessment evidence for port shutdown and VTY/security settings],
  height: 7.4cm,
)

Every unused switch port receives a separate assessment item. This explains why the activity initially showed many incorrect entries before the port shutdown step was completed. After `FastEthernet0/2-24` and `GigabitEthernet0/2` were shut down, the SW1 port-status items changed to correct.

== Security Analysis

#tbl(
  table(
    columns: (4.2cm, 5.3cm, 5.2cm),
    inset: 4.5pt,
    stroke: 0.45pt,
    [#cellhead[Control]], [#cellhead[Purpose]], [#cellhead[Risk Reduced]],
    [`service password-encryption`],
    [Encrypts plaintext passwords in the configuration],
    [Casual disclosure from `show running-config`],

    [`security passwords min-length 10`],
    [Rejects weak short passwords],
    [Password guessing and weak credential use],

    [`enable secret`],
    [Protects privileged EXEC access],
    [Unauthorized administrative changes],

    [`ip domain-name netsec.com` + RSA],
    [Enables SSH key generation],
    [Inability to use encrypted remote management],

    [`transport input ssh`],
    [Allows SSH and rejects Telnet on VTY lines],
    [Plaintext remote login exposure],

    [`login local`],
    [Uses local username database for VTY authentication],
    [Unauthenticated or line-only remote access],

    [`exec-timeout 6`],
    [Closes idle remote sessions],
    [Unattended administrative sessions],

    [`login block-for`],
    [Temporarily blocks repeated failed login attempts],
    [Simple brute-force login attempts],

    [`shutdown` unused ports],
    [Disables unused physical access points],
    [Unauthorized device attachment],
  ),
  [Security purpose of the main configuration commands],
)

The configuration is appropriate for an introductory security lab because it applies a layered set of controls. No single command fully secures the network. Instead, the lab combines identity configuration, credential control, encrypted management access, login throttling, interface shutdown, and persistence through startup configuration.

== Limitations

The activity confirms the required Packet Tracer scoring items, but it remains a controlled simulation. It does not evaluate enterprise features such as AAA with an external server, SSH version enforcement, access-class restrictions on VTY lines, management VLAN separation, port security, DHCP snooping, dynamic ARP inspection, syslog, SNMPv3, or centralized configuration backup. Those controls would be reasonable next steps in a larger secure campus network design, but they are outside this lab's stated requirements.

= Conclusion

The laboratory task was completed successfully. PCA was assigned the required IP address and default gateway. RTA was configured with the correct LAN interface address, baseline password hardening, local user authentication, SSH support through RSA keys, login blocking, SSH-only VTY access, and startup configuration persistence. SW1 was configured with the correct VLAN 1 management address, default gateway, corresponding SSH and password hardening, VTY timeout, local login authentication, and administrative shutdown on all unused ports.

The final Packet Tracer assessment confirms successful completion of the activity. The main technical lesson is that secure device preparation is a disciplined checklist: management addressing must be correct, remote access must be encrypted, credentials must not be weak or plaintext, unused interfaces should be disabled, and the final state must be saved. The troubleshooting process also shows why device verification commands are essential before applying configuration blocks, especially when switching console access between a router and a switch.

#pagebreak()
#outline_entry([References])
#centered_title([REFERENCES])
#bibliography("references.bib", style: "ieee", title: none, full: true)
