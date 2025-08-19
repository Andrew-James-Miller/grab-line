#[ grab_line.nim
The Grab Line Command Line Interface

:Author: Andrew James Miller
:Email: andrewmiller.professional+git@gmail.com
:Website: https://www.andrewjamesmiller.org/
:Version: 1.0.0 of 2025-08-18

This software is licensed under the MIT License, which permits use, modification, and distribution, subject to the terms detailed in the LICENSE file.
See https://opensource.org/licenses/MIT for the full text of the MIT License.

(c) Copyright 2025 Andrew J. Miller. All rights reserved. ]#

##[ A tiny, compiled program that reads a specific line from piped input.

This initial version is the *Minimum Viable Product (MVP)*. It is *not* robust!

Timing considerations:

  - This program has *O(n) time complexity*, where `n` is the ``number of lines`` in the ``input stream``.
  - I *wanted* this program to have *O(1) time complexity*, but I could not find a way to do it in the standard library.

Limitations:

  - There is *no error handling*.
  - Providing a ``line number`` that is not in the ``input stream`` is *undefined behavior*.

Inputs:

  - `n` (``first argument``; ``line number``)
  - `stdin` (``input stream``; ``lines of text``)

Output: ``a single line of text``

Usage:

PowerShell

```powershell
Get-Content <some_file.txt> | grab_line.exe <line_number>
```

Unix Shell

```bash
cat <some_file> | grab_line <line_number>
```

Example:

`todo_list.txt`

```text
Email team about project update @computer
Buy milk, eggs, and bread at store @errands
Call dentist to schedule checkup @phone
Research vacation spots online @computer
```

Run the program as described above.

```bash
cat todo_list.txt | grab_line 3
```

Example output:

```text
Call dentist to schedule checkup @phone
```
]##

import std/cmdline, std/parseutils, std/syncio

var n: int ## ``line number`` to grab from ``standard input``.
discard parseInt(paramStr(1), n)
  # Capture the ``line number input`` from the ``first argument`` into `n`.
while 1 < n:
  # Read until **just before** the ``desired line`` by counting down. This is the source of the *O(n) time complexity*.
  discard readLine(stdin)
  n -= 1
  # `while` the ``variable of the specified line number (n)`` still has meat on its bones, eat **both** a line from ``standard input`` and take a bite out of `n`.
echo readLine(stdin) # **The ``next line`` is what the user wants.** Give it to the **user**.
