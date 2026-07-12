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
    <article className="quiet-card magnetic-hover overflow-hidden rounded-lg backdrop-blur group-hover:border-chinampa/24 group-hover:shadow-[0_28px_78px_rgba(17,24,39,0.16)]">
      <div className="relative aspect-[4/3] overflow-hidden">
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
      <div className="space-y-5 p-5">
        <div>
          <div className="flex items-center justify-between gap-3 text-sm text-obsidian/62">
            <span>{activity.borough}</span>
            <span className="inline-flex items-center gap-1">
              <Star aria-hidden="true" size={15} className="fill-maiz text-maiz" />
              {activity.rating}
            </span>
          </div>
          <h3 className="mt-2 font-display text-3xl font-semibold leading-[0.98] tracking-tight">{activity.name}</h3>
          <p className="mt-2 line-clamp-3 text-sm leading-6 text-obsidian/70">{activity.shortDescription}</p>
          {href && <p className="mt-3 inline-flex items-center rounded-full bg-chinampa/10 px-3 py-1 text-sm font-semibold text-chinampa">{detailLabel}</p>}
        </div>
        <div className="grid grid-cols-2 gap-3 text-sm text-obsidian/70">
          <span className="inline-flex items-center gap-2 rounded bg-cantera/45 px-3 py-2">
            <MapPin aria-hidden="true" size={16} />
            {activity.borough}
          </span>
          <span className="inline-flex items-center gap-2 rounded bg-cantera/45 px-3 py-2">
            <CalendarDays aria-hidden="true" size={16} />
            {formatDuration(activity.durationMinutes)}
          </span>
        </div>
        <div className="flex items-center justify-between border-t border-obsidian/10 pt-4">
          <div>
            <p className="font-mono text-xs uppercase text-obsidian/55">Compatibilidad</p>
            <p className="font-display text-4xl font-semibold leading-none">
              {scoredActivity ? (
                <>
                  {scoredActivity.weatherScore}<span className="text-lg text-obsidian/45">/100</span>
                </>
              ) : (
                <span className="text-2xl">Activa</span>
              )}
            </p>
          </div>
          <div className="text-right">
            <p className="font-semibold">{formatMoney(activity.pricePerPerson)}</p>
            <p className="text-xs text-obsidian/55">por persona</p>
          </div>
        </div>
      </div>
    </article>
  );

  if (!href) return card;

  return (
    <Link
      href={href}
      className="group block rounded-lg focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-chinampa focus-visible:ring-offset-2"
      aria-label={`Ver toda la información de ${activity.name}`}
    >
      {card}
    </Link>
  );
}
