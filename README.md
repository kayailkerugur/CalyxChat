# CalyxChat – Secure Messaging

CalyxChat is an open-source messaging application focused on privacy, transparency and user control.

Unlike many messaging platforms, CalyxChat is designed so that messages are stored locally on the user's device and encrypted. The server does not have access to readable message content.

The main goal of this project is to create a messaging platform where users can clearly see and verify how encryption works in the background.

---

# Philosophy

Many messaging applications claim to use encryption, but the internal process is often hidden.

CalyxChat follows a different philosophy:

• Encryption mechanisms are open and inspectable  
• The project is fully open-source  
• Users can verify how their messages are protected

This project aims to make encryption visible, understandable, and trustworthy.

---

# Core Features

### End-to-End Encryption
Messages are encrypted before leaving the device and decrypted only on the recipient’s device.

### Local Message Storage
Messages are stored locally on the phone instead of permanently on a server.

### Open Security Design
All cryptographic logic is public and reviewable.

### Transparent Encryption Status
Users can clearly see whether encryption is active while sending or receiving messages.

### Minimal Server Trust
The server acts only as a message relay, not a message reader.

---

# Technology

CalyxChat is being developed using modern technologies.

### Mobile
SwiftUI

### Local Storage
SwiftData

### Security
Modern cryptographic primitives will be used for message protection.

The goal is to build a secure architecture first, then expand functionality.

---

# Why Open Source?

Security should not depend on trust.

It should depend on verification.

By making CalyxChat open source:

• Developers can audit the encryption logic  
• Security researchers can analyze the protocol  
• Users can trust the system by inspecting the code

---

# Project Status

This project is currently in early development.

Core components being built:

• Encrypted messaging structure  
• Local message storage  
• Secure communication architecture  
• Transparent encryption indicators in the UI

---

# Contributing

Contributions, ideas, and security feedback are welcome.

If you find a vulnerability or improvement, please open an issue or submit a pull request.

---

# Security Note

CalyxChat is an experimental open-source project.

Until the encryption system is fully audited and tested, it should not be used for highly sensitive communications.

---

# License

This project will be released under an open-source license.
