# Bootloader

This project is an educational bootloader simulation written in 8086 Assembly.

The main purpose of the project is to explore how a computer starts an operating system, beginning from low-level concepts such as memory addressing, BIOS interrupts, disk access, and kernel loading.

## Current Status

The project is currently in development.

At the moment, the bootloader can:

- Initialize the data segment
- Display text using BIOS interrupt 10h
- Execute custom Assembly procedures

Planned features include:

- Reading sectors from disk using BIOS interrupt 13h
- Loading a kernel into memory
- Transferring execution control to the loaded kernel

## Architecture

The intended boot process is:

1. Execute the bootloader
2. Locate the kernel on disk
3. Read the kernel using the CHS (Cylinder-Head-Sector) addressing method
4. Load the kernel into a predefined memory location
5. Transfer execution to the kernel

## Goal

The goal of this project is not to create a production-ready bootloader.

Instead, it serves as a personal learning project to better understand:

- 8086 Assembly
- BIOS services
- Memory segmentation
- Low-level operating system boot mechanisms

The project will continue to evolve as new concepts are learned and implemented.
