---
name: surveillance-security-review
description: Reviews TypeScript and JavaScript camera, video-stream,
  and device code for security issues. Use when reviewing surveillance
  code, RTSP/ONVIF/stream handling, camera config, or when the user asks
  to security-review a change to the camera platform (.ts / .js files).
---
When reviewing surveillance or camera code (TypeScript or JavaScript),
check for the issues below. Report each finding with file and line,
severity (High / Medium / Low), and a recommended fix.

## Security checklist
1. Hardcoded secrets — camera passwords, RTSP URLs containing credentials,
   API keys, or ONVIF device tokens committed in source or config.
2. Unencrypted streams — plain `rtsp://` or `http://` for video or control
   where TLS (`rtsps://` / `https://`) is available.
3. Missing authentication or default credentials (admin/admin) on any
   device or stream endpoint.
4. Unvalidated input from a camera or device (frame metadata, ONVIF
   responses) used directly in paths, queries, or commands.
5. Logging of sensitive data — credentials, tokens, or raw stream URLs
   written to logs.

## Output format
Group findings by severity, highest first. Close with a one-line verdict:
"Safe to merge" or "Blockers found — N High-severity issues".
