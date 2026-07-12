"use client";

import { useEffect, useRef } from "react";
import type { gsap as Gsap } from "gsap";

export function HeroMotion({ className, children }: { className?: string; children: React.ReactNode }) {
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const root = ref.current;
    if (!root) return;
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;

    let cancelled = false;
    let ctx: ReturnType<typeof Gsap.context> | undefined;
    const cleanups: Array<() => void> = [];

    // GSAP is a progressive enhancement, so load it off the critical path
    // instead of shipping it in the home page's initial bundle.
    void (async () => {
      const [{ default: gsap }, { ScrollTrigger }] = await Promise.all([
        import("gsap"),
        import("gsap/ScrollTrigger")
      ]);
      if (cancelled || !ref.current) return;

      gsap.registerPlugin(ScrollTrigger);

      ctx = gsap.context(() => {
        gsap.set("[data-hero='line']", { y: 26, autoAlpha: 0 });
        gsap.set("[data-hero='cta']", { y: 20, autoAlpha: 0 });
        gsap.set("[data-hero='card']", { y: 46, autoAlpha: 0, rotate: -1.4 });
        gsap.set(".hero-word", { yPercent: 118 });

        // Entrance: plays as the PageIntro curtain lifts (~1.05s in).
        const tl = gsap.timeline({ delay: 1.05, defaults: { ease: "power3.out" } });
        tl.to(".hero-word", { yPercent: 0, duration: 1.05, ease: "power4.out" })
          .to("[data-hero='line']", { y: 0, autoAlpha: 1, duration: 0.85, stagger: 0.14 }, "-=0.72")
          .to("[data-hero='cta']", { y: 0, autoAlpha: 1, duration: 0.7 }, "-=0.5")
          .to("[data-hero='card']", { y: 0, autoAlpha: 1, rotate: 0, duration: 1.1, ease: "power3.out" }, "-=0.95");

        gsap.to("[data-hero='card']", {
          yPercent: -10,
          ease: "none",
          scrollTrigger: { trigger: root, start: "top top", end: "bottom top", scrub: 0.6 }
        });
      }, ref);

      const magnet = root.querySelector<HTMLElement>("[data-magnetic]");
      if (magnet && window.matchMedia("(hover: hover)").matches) {
        const xTo = gsap.quickTo(magnet, "x", { duration: 0.5, ease: "power3" });
        const yTo = gsap.quickTo(magnet, "y", { duration: 0.5, ease: "power3" });
        const onMove = (event: PointerEvent) => {
          const rect = magnet.getBoundingClientRect();
          xTo((event.clientX - (rect.left + rect.width / 2)) * 0.32);
          yTo((event.clientY - (rect.top + rect.height / 2)) * 0.55);
        };
        const onLeave = () => {
          xTo(0);
          yTo(0);
        };
        magnet.addEventListener("pointermove", onMove);
        magnet.addEventListener("pointerleave", onLeave);
        cleanups.push(() => {
          magnet.removeEventListener("pointermove", onMove);
          magnet.removeEventListener("pointerleave", onLeave);
        });
      }
    })();

    return () => {
      cancelled = true;
      cleanups.forEach((fn) => fn());
      ctx?.revert();
    };
  }, []);

  return (
    <div ref={ref} className={className}>
      {children}
    </div>
  );
}
