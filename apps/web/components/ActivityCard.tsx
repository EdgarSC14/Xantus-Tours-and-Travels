import Image from "next/image";
import Link from "next/link";
import { CalendarDays, MapPin, Star } from "lucide-react";
import type { Activity, ScoredActivity } from "@xantus/shared";
import { formatDuration, formatMoney } from "@/lib/format";

const badgeStyle: Record<ScoredActivity["recommendation"], string> = {
  HIGHLY_RECOMMENDED: "bg-chinampa text-white",
  RECOMMENDED: "bg-maiz text-obsidian",
  ACCEPTABLE: "bg-papel text-obsidian",
  NOT_RECOMMENDED: "bg-tezontle text-white",
  WEATHER_WARNING: "bg-jacaranda text-white"
};

export function ActivityCard({
  activity,
  showRecommendationBadge = true,
  detailHref,
  detailLabel = "Ver toda la información"
}: {
  activity: Activity | ScoredActivity;
  showRecommendationBadge?: boolean;
  detailHref?: string;
  detailLabel?: string;
}) {
  const scoredActivity = "weatherScore" in activity ? activity : null;
  const href = detailHref ?? (activity.slug ? `/actividades/${activity.slug}` : undefined);

  const card = (
    <article className="quiet-card magnetic-hover flex h-full flex-col overflow-hidden rounded-lg backdrop-blur group-hover:border-chinampa/24 group-hover:shadow-[0_28px_78px_rgba(17,24,39,0.16)]">
      <div className="relative aspect-[4/3] shrink-0 overflow-hidden">
        <Image
          src={activity.imageUrl}
          alt={activity.name}
          fill
          sizes="(min-width: 1024px) 33vw, (min-width: 640px) 50vw, 100vw"
          className="object-cover transition duration-700 group-hover:scale-[1.04]"
        />
        <div className="absolute inset-0 bg-gradient-to-t from-obsidian/52 via-obsidian/6 to-transparent" />
        {showRecommendationBadge && scoredActivity && (
          <span className={`absolute left-3 top-3 rounded-full px-3 py-1 text-xs font-bold shadow-soft ${badgeStyle[scoredActivity.recommendation]}`}>
            {scoredActivity.recommendationLabel}
          </span>
        )}
        <span className="absolute bottom-3 left-3 rounded-full bg-white/92 px-3 py-1 text-xs font-semibold text-obsidian shadow-sm backdrop-blur">
          {activity.category}
        </span>
      </div>

      <div className="flex flex-1 flex-col p-5">
        <div className="flex flex-1 flex-col">
          <div className="flex items-center justify-between gap-3 text-xs font-medium uppercase tracking-wide text-obsidian/55">
            <span className="truncate">{activity.borough}</span>
            <span className="inline-flex shrink-0 items-center gap-1 normal-case tracking-normal text-obsidian/70">
              <Star aria-hidden="true" size={14} className="fill-maiz text-maiz" />
              {activity.rating}
            </span>
          </div>

          <h3 className="mt-2 line-clamp-2 min-h-[3.25rem] font-display text-xl font-semibold leading-tight tracking-tight">{activity.name}</h3>

          <p className="mt-2 line-clamp-3 min-h-[4.5rem] text-sm leading-6 text-obsidian/70">{activity.shortDescription}</p>

          <div className="mt-4 grid grid-cols-2 gap-2 text-xs text-obsidian/70">
            <span className="inline-flex items-center gap-1.5 rounded bg-cantera/45 px-2.5 py-2">
              <MapPin aria-hidden="true" size={14} className="shrink-0" />
              <span className="truncate">{activity.borough}</span>
            </span>
            <span className="inline-flex items-center gap-1.5 rounded bg-cantera/45 px-2.5 py-2">
              <CalendarDays aria-hidden="true" size={14} className="shrink-0" />
              <span className="truncate">{formatDuration(activity.durationMinutes)}</span>
            </span>
          </div>

          {href ? (
            <p className="mt-3 inline-flex w-fit items-center rounded-full bg-chinampa/10 px-3 py-1 text-xs font-semibold text-chinampa">{detailLabel}</p>
          ) : null}
        </div>

        <div className="mt-5 flex items-end justify-between border-t border-obsidian/10 pt-4">
          <div>
            <p className="font-mono text-[10px] uppercase tracking-wider text-obsidian/55">Compatibilidad</p>
            <p className="font-display text-2xl font-semibold leading-none">
              {scoredActivity ? (
                <>
                  {scoredActivity.weatherScore}
                  <span className="text-sm text-obsidian/45">/100</span>
                </>
              ) : (
                "Activa"
              )}
            </p>
          </div>
          <div className="text-right">
            <p className="text-lg font-semibold leading-none">{formatMoney(activity.pricePerPerson)}</p>
            <p className="mt-1 text-xs text-obsidian/55">por persona</p>
          </div>
        </div>
      </div>
    </article>
  );

  if (!href) return card;

  return (
    <Link
      href={href}
      className="group block h-full rounded-lg focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-chinampa focus-visible:ring-offset-2"
      aria-label={`Ver toda la información de ${activity.name}`}
    >
      {card}
    </Link>
  );
}
