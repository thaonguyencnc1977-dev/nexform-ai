# JDP format investigation — NEXFORM AI

## Target
- Target application: JDPaint 5.21
- Target extension: .JDP only
- User-provided reference file: `PLT RONG.jdp`

## Direct observations from the supplied sample
- File size: 198,672,384 bytes (about 189.4 MiB).
- First 8 bytes: `4A 44 50 41 49 4E 54 00`, ASCII `JDPAINT\0`.
- Little-endian 32-bit value at offset 0x14: `0x00005021`.
- The file is binary and contains large non-text regions. The header alone does not define the full object serialization.

These observations are evidence about this one file only. They do not establish the complete JDP 5.21 specification or prove that the value at 0x14 is definitively a version field.

## Current conclusion
A valid JDP exporter cannot be derived safely from one large example file. Writing a guessed header around a mesh, or renaming another format to .JDP, would create a misleading and likely unusable file. No JDP export capability is claimed yet.

## Reference files needed to build and validate a writer
Please provide several small files saved directly by JDPaint 5.21:
1. A new project containing one simple primitive or flat rectangle.
2. A second project containing one simple relief/model.
3. If possible, the same simple project saved once, changed in one property (for example size), and saved again.

Keep each sample small and avoid unrelated artwork. If practical, also provide screenshots showing the object and its dimensions in JDPaint 5.21. Do not overwrite the original reference file.

## Acceptance test
A generated file may be labelled JDP only after JDPaint 5.21 opens it without an error, displays the intended geometry, and reports the expected dimensions. Re-saving and reopening the file should also be checked.


## Public workflow research (2026-12-08)
- A Vietnamese JDPaint 5.21 tutorial describes importing an STL through **File → Import → 3D Model…**, choosing **STL File (*.stl)**, then reconstructing the mesh in JDPaint. This supports an STL handoff workflow, not direct JDP serialization.
- Public descriptions of JDPaint design editions state that projects are saved as `.jdp`; they do not publish a complete binary file specification or an official third-party JDP writer API.
- Therefore the current workspace now exports a real STL intermediate for import into JDPaint. The user must save the imported project from JDPaint as `.JDP`. This must not be described as direct JDP export.
- Direct .JDP writing remains blocked pending a vendor-published format/API or a documented supported conversion interface. Do not infer or fabricate the proprietary serialization.
