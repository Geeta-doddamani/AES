# 256-Bit AES RTL Design and Synthesis

RTL implementation of a 256-bit AES (Advanced Encryption Standard) encryption and decryption core, designed in Verilog HDL and synthesized using Cadence and Synopsys Design Compiler.

## Overview

This project implements the AES-256 algorithm at the RTL level, covering both the encryption (cipher) and decryption (inverse cipher) datapaths, along with key expansion. The design was verified through functional simulation and synthesized to analyze timing, area, and power characteristics.

## Tools Used

- **HDL:** Verilog
- **Simulation:** Synopsys VCS , Cadence Xcelium 
- **Synthesis:** Cadence Genus, Synopsys Design Compiler

## Module Breakdown

- `aes_core.v` — Top-level module integrating encipher, decipher, and key memory blocks
- `aes_encipher_block.v` — Implements the AES encryption round transformations
- `aes_decipher_block.v` — Implements the AES decryption (inverse) round transformations
- `aes_key_mem.v` — Key expansion / key schedule module generating round keys
- `aes_sbox.v` — Substitution box (S-box) used during encryption
- `aes_inv_sbox.v` — Inverse S-box used during decryption
- `tb_aes_core.v` — Testbench for functional verification of `aes_core.v` -
- `es_gated.sdc — Synopsys Design Constraints (SDC) file specifying clock and timing constraints for synthesis
## Synthesis Results

Synthesized using Cadence Genus and Synopsys Design Compiler, with timing constraints defined in aes_gated.sdc. Reports reviewed for timing, area, and power to understand synthesis quality and design efficiency.

## Project Status

RTL design and functional verification complete. Synthesis performed and reports reviewed.

## Author

**Geeta Keshav Doddamani**
M.Tech VLSI Design, Cambridge Institute of Technology
[LinkedIn](https://www.linkedin.com/in/geeta-doddamani-b3178926a)
