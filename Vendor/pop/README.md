Vendored from https://github.com/Mobiel-Bekeken/pop at tag 1.0.13
(commit 677fa4808d592a27a8238d77a231f71b7d68eae9).

Source code is unchanged. LICENSE and PATENTS are retained.
Built as the local pop target in the root Package.swift.

The include directory uses forwarding headers to expose the original headers
without exposing implementation files as public headers.
The module umbrella header is a regular file so relative imports resolve
consistently when SwiftPM builds this library as an app dependency.
