"use client";

import { useEffect, useState } from "react";
import { CloudRain } from "lucide-react";
import type { WeatherSnapshot } from "@xantus/shared";

export function LiveWeatherCard({ initialWeather }: { initialWeather: WeatherSnapshot }) {
  const [weather, setWeather] = useState(initialWeather);
  const [updatedAt, setUpdatedAt] = useState(() => currentTimeLabel());

  useEffect(() => {
    let alive = true;

    async function refresh() {
      const response = await fetch("/api/weather/recommendations?fresh=1", { cache: "no-store" });
      if (!response.ok) return;
      const data = (await response.json()) as { weather: WeatherSnapshot };
      if (!alive) return;
      setWeather(data.weather);
      setUpdatedAt(currentTimeLabel());
    }

    const interval = window.setInterval(refresh, 5 * 60 * 1000);
    refresh();

    return () => {
      alive = false;
      window.clearInterval(interval);
    };
  }, []);

  return (
    <aside className="self-end rounded-lg bg-white/92 p-5 text-obsidian shadow-soft backdrop-blur" aria-live="polite">
      <div className="flex items-center justify-between gap-3">
        <p className="font-mono text-xs uppercase text-obsidian/55">Clima actual</p>
        <p className="font-mono text-[0.68rem] uppercase text-obsidian/45">{updatedAt}</p>
      </div>
      <div className="mt-3 flex items-end justify-between gap-4">
        <div>
          <p className="font-display text-6xl font-semibold">{weather.temperature}°</p>
          <p className="text-obsidian/72">{weather.condition}</p>
        </div>
        <CloudRain aria-hidden="true" size={54} className="text-jacaranda" />
      </div>
      <dl className="mt-6 grid grid-cols-3 gap-3 text-sm">
        <div className="rounded bg-cantera/60 p-3">
          <dt className="text-obsidian/55">Lluvia</dt>
          <dd className="font-semibold">{weather.rainProbability}%</dd>
        </div>
        <div className="rounded bg-cantera/60 p-3">
          <dt className="text-obsidian/55">Viento</dt>
          <dd className="font-semibold">{weather.windSpeed} km/h</dd>
        </div>
        <div className="rounded bg-cantera/60 p-3">
          <dt className="text-obsidian/55">UV</dt>
          <dd className="font-semibold">{weather.uvIndex}</dd>
        </div>
      </dl>
    </aside>
  );
}

function currentTimeLabel() {
  return new Intl.DateTimeFormat("es-MX", {
    hour: "2-digit",
    minute: "2-digit"
  }).format(new Date());
}
