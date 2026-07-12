"use client";

import { useEffect, useRef, useState } from "react";

export function ScrollReveal({
  children,
  className = "",
  delay = 0
}: {
  children: React.ReactNode;
  className?: string;
  delay?: number;
}) {
  const [mounted, setMounted] = useState(false);
  const [visible, setVisible] = useState(false);
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const node = ref.current;
    if (!node) return;
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
      setMounted(true);
      setVisible(true);
      return;
    }

    const rect = node.getBoundingClientRect();
    const inInitialView = rect.top < window.innerHeight && rect.bottom > 0;
    setVisible(inInitialView);
    setMounted(true);

    const observer = new IntersectionObserver(
      ([entry]) => {
        if (!entry?.isIntersecting) return;
        setVisible(true);
        observer.disconnect();
      },
      // threshold 0 so blocks taller than the viewport (e.g. the provider's
      // full activity list) still reveal; a percentage threshold never fires
      // for elements that can't show that fraction on screen at once.
      { threshold: 0, rootMargin: "0px 0px -8% 0px" }
    );

    observer.observe(node);
    return () => observer.disconnect();
  }, []);

  return (
    <div ref={ref} className={`reveal ${!mounted || visible ? "reveal-in" : ""} ${className}`} style={{ transitionDelay: `${delay}ms` }}>
      <div className={className.includes("h-full") ? "h-full" : undefined}>{children}</div>
    </div>
  );
}
