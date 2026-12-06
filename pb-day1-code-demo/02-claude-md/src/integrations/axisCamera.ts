// src/integrations/axisCamera.ts
// Axis camera integration that follows the conventions in CLAUDE.md:
// TLS endpoint, credentials from config, validated input.
import { loadDeviceConfig } from "../api/config";

const HOST_PATTERN = /^[a-zA-Z0-9.-]+$/;

export async function pullSnapshot(host: string): Promise<Response> {
  if (!HOST_PATTERN.test(host)) {
    throw new Error("Invalid host");
  }
  const { token } = loadDeviceConfig(host);
  const url = `https://${host}/axis-cgi/jpg/image.cgi`;
  return fetch(url, { headers: { Authorization: `Bearer ${token}` } });
}
