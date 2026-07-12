"use client";

import { useEffect, useState } from "react";
import Image from "next/image";

export function PageIntro() {
  const [done, setDone] = useState(false);

  useEffect(() => {
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
      setDone(true);
      return;
    }
    const timer = window.setTimeout(() => setDone(true), 1850);
    return () => window.clearTimeout(timer);
  }, []);

  if (done) return null;

  return (
    <div className="page-intro" aria-hidden="true">
      <div className="page-intro-mark">
        <Image src="/logo.png" alt="" width={740} height={363} priority className="page-intro-logo" />
        <span className="page-intro-line" />
      </div>
    </div>
  );
}
