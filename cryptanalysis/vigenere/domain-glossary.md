# Vigenere Cryptanalysis Domain Glossary

This glossary defines a constrained exercise in which several Vietnamese personal names are normalized and encrypted with the same repeating Vigenere key.

## Canonical terms

**Plaintext name**
A person's full name after diacritics and spaces have been removed, leaving only the uppercase letters A through Z. Avoid the ambiguous terms raw name and original string.

**Ciphertext**
The uppercase A through Z sequence produced by Vigenere encryption of one plaintext name. Avoid cyber text and secret string.

**Ciphertext set**
Two or more ciphertexts created with the same shared key. Do not model the set as one concatenated ciphertext because key alignment restarts for each name.

**Shared secret key**
A sequence of four to six uppercase letters repeated cyclically for every plaintext in the set. Avoid password and private key because those terms imply different security properties.

**Valid family name**
A plaintext prefix in the exercise's allowed family-name set: NGUYEN, LE, TRAN, PHAM, HOANG or HUYNH, VU or VO, PHAN, TRUONG, BUI, and DANG.

**Cryptanalysis solution**
One shared key and the corresponding plaintext names such that every plaintext begins with a valid family name and re-encryption exactly reproduces every ciphertext.

## Validity conditions

Let letters map to integers from 0 through 25. For plaintext letter P at position i and key letter K at position i modulo the key length:

    C_i = (P_i + K_i) mod 26
    P_i = (C_i - K_i) mod 26

A candidate is accepted only if all ciphertexts round-trip exactly under the same four-to-six-letter key. A plausible-looking name is not sufficient evidence.
