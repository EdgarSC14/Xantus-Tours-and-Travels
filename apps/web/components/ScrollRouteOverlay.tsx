"use client";

import { useEffect, useRef } from "react";

export function ScrollRouteOverlay() {
  const ref = useRef<SVGSVGElement>(null);

  useEffect(() => {
    const node = ref.current;
    if (!node || window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;

    const update = () => {
      const rect = node.getBoundingClientRect();
      const viewport = window.innerHeight || 1;
      const progress = Math.min(1, Math.max(0, (viewport - rect.top) / (viewport + rect.height)));
      node.style.setProperty("--route-progress", String(progress));
    };

    update();
    window.addEventListener("scroll", update, { passive: true });
    window.addEventListener("resize", update);
    return () => {
      window.removeEventListener("scroll", update);
      window.removeEventListener("resize", update);
    };
  }, []);

  return (
    <svg ref={ref} className="route-overlay" viewBox="0 0 900 620" fill="none" aria-hidden="true">
      <path
        className="route-shadow"
        d="M76 470 C176 330 254 462 352 306 C446 158 576 212 632 128 C690 42 766 96 824 54"
      />
      <path
        className="route-line"
        pathLength="1"
        d="M76 470 C176 330 254 462 352 306 C446 158 576 212 632 128 C690 42 766 96 824 54"
      />
      <g className="route-pin route-pin-a">
        <circle cx="76" cy="470" r="13" />
        <circle cx="76" cy="470" r="4" />
      </g>
      <g className="route-pin route-pin-b">
        <circle cx="352" cy="306" r="13" />
        <circle cx="352" cy="306" r="4" />
      </g>
      <g className="route-pin route-pin-c">
        <circle cx="824" cy="54" r="13" />
        <circle cx="824" cy="54" r="4" />
      </g>
    </svg>
  );
}
