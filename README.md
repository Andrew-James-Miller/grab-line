# The Grab Line Command Line Interface

A tiny, compiled program that reads a specific line from piped input.

This initial version is the *Minimum Viable Product (MVP)*. It is *not* robust!

## Timing considerations:

  - This program has *O(n) time complexity*, where `n` is the ``number of lines`` in the ``input stream``.
  - I *wanted* this program to have *O(1) time complexity*, but I could not find a way to do it in the standard library.

## Limitations:

  - There is *no error handling*.
  - Providing a ``line number`` that is not in the ``input stream`` is *undefined behavior*.

## Inputs:

  - `n` (``first argument``; ``line number``)
  - `stdin` (``input stream``; ``lines of text``)

## Output:
  - ``a single line of text``

## Usage:

PowerShell

```powershell
Get-Content <some_file.txt> | grab_line.exe <line_number>
```

Unix Shell

```bash
cat <some_file> | grab_line <line_number>
```

## Example:

``todo_list.txt``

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

This software is licensed under the MIT License, which permits use, modification, and distribution, subject to the terms detailed in the LICENSE file. See https://opensource.org/licenses/MIT for the full text of the MIT License.

(c) Copyright 2025 Andrew J. Miller. All rights reserved.
