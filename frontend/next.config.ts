import type { NextConfig } from "next";
import path from "path";

const nextConfig: NextConfig = {
  // Koristi src/app umesto app u root direktorijumu
  turbopack: {
    root: path.resolve(__dirname),
  },
};

export default nextConfig;
