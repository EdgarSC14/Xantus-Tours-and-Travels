import Image from "next/image";
import Link from "next/link";
import { CalendarDays, MapPin, Star } from "lucide-react";
import type { ScoredActivity } from "@xantus/shared";
import { formatDuration, formatMoney } from "@/lib/format";

const badgeStyle: Record<ScoredActivity["recommendation"], string> = {
  HIGHLY_RECOMMENDED: "bg-chinampa text-white",
  RECOMMENDED: "bg-maiz text-obsidian",
  ACCEPTABLE: "bg-white text-obsidian",
  NOT_RECOMMENDED: "bg-tezontle text-white",
  WEATHER_WARNING: "bg-jacaranda text-white"
};

export function ActivityCard({
  activity,
  showRecommendationBadge = true,
  detailHref,
  detailLabel = "Ver toda la información"
}: {
  activity: ScoredActivity;
  showRecommendationBadge?: boolean;
  detailHref?: string;
  detailLabel?: string;
}) {
  const href = detailHref ?? (activity.slug ? `/actividades/${activity.slug}` : undefined);

  const card = (
    <article className="overflow-hidden rounded-lg border border-obsidian/10 bg-white/95 shadow-soft backdrop-blur transition duration-300 group-hover:-translate-y-1 group-hover:shadow-[0_24px_70px_rgba(15,23,42,0.2)]">
      <div className="relative aspect-[4/3]">
        <Image
          src={activity.imageUrl}
          alt={activity.name}
          fill
          sizes="(min-width: 1024px) 33vw, (min-width: 640px) 50vw, 100vw"
          className="object-cover"
        />
        {showRecommendationBadge && (
          <span className={`absolute left-3 top-3 rounded px-3 py-1 text-xs font-bold ${badgeStyle[activity.recommendation]}`}>
            {activity.recommendationLabel}
          </span>
        )}
      </div>
      <div className="space-y-4 p-5">
        <div>
          <div className="flex items-center justify-between gap-3 text-sm text-obsidian/65">
            <span>{activity.category}</span>
            <span className="inline-flex items-center gap-1">
              <Star aria-hidden="true" size={15} className="fill-maiz text-maiz" />
              {activity.rating}
            </span>
          </div>
          <h3 className="mt-2 font-display text-2xl font-semibold leading-tight">{activity.name}</h3>
          <p className="mt-2 line-clamp-3 text-sm leading-6 text-obsidian/70">{activity.shortDescription}</p>
          {href && <p className="mt-2 text-sm font-semibold text-chinampa">{detailLabel}</p>}
        </div>
        <div className="grid grid-cols-2 gap-3 text-sm text-obsidian/70">
          <span className="inline-flex items-center gap-2">
            <MapPin aria-hidden="true" size={16} />
            {activity.borough}
          </span>
          <span className="inline-flex items-center gap-2">
            <CalendarDays aria-hidden="true" size={16} />
            {formatDuration(activity.durationMinutes)}
          </span>
        </div>
        <div className="flex items-center justify-between border-t border-obsidian/10 pt-4">
          <div>
            <p className="font-mono text-xs uppercase text-obsidian/55">Compatibilidad</p>
            <p className="font-display text-3xl font-semibold">{activity.weatherScore}/100</p>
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
