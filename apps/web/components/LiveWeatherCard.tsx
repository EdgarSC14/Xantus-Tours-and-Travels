"use client";

import { useEffect, useState } from "react";
import { Cloud, CloudFog, CloudRain, CloudSnow, Sun, CloudSun, Zap } from "lucide-react";
import type { WeatherSnapshot } from "@xantus/shared";

export function LiveWeatherCard({ initialWeather }: { initialWeather: WeatherSnapshot }) {
  const [weather, setWeather] = useState(initialWeather);
  const [updatedAt, setUpdatedAt] = useState(() => currentTimeLabel());
  const WeatherIcon = weatherIcon(weather);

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
    <aside className="glass-panel self-end rounded-lg p-5 text-obsidian" aria-live="polite">
      <div className="flex items-center justify-between gap-3">
        <p className="font-mono text-xs uppercase tracking-[0.2em] text-obsidian/55">Clima actual</p>
        <p className="font-mono text-[0.68rem] uppercase text-obsidian/45">{updatedAt}</p>
      </div>
      <div className="mt-3 flex items-end justify-between gap-4">
        <div>
          <p className="font-display text-7xl font-semibold leading-none tracking-tight">{weather.temperature}°</p>
          <p className="text-obsidian/72">{weather.condition}</p>
        </div>
        <div className="grid size-16 place-items-center rounded bg-jacaranda/12 text-jacaranda">
          <WeatherIcon aria-hidden="true" size={42} />
        </div>
      </div>
      <dl className="mt-6 grid grid-cols-3 gap-3 text-sm">
        <div className="rounded bg-white/58 p-3">
          <dt className="text-obsidian/55">Lluvia</dt>
          <dd className="font-semibold">{weather.rainProbability}%</dd>
        </div>
        <div className="rounded bg-white/58 p-3">
          <dt className="text-obsidian/55">Viento</dt>
          <dd className="font-semibold">{weather.windSpeed} km/h</dd>
        </div>
        <div className="rounded bg-white/58 p-3">
          <dt className="text-obsidian/55">UV</dt>
          <dd className="font-semibold">{weather.uvIndex}</dd>
        </div>
      </dl>
    </aside>
  );
}

function weatherIcon(weather: WeatherSnapshot) {
  const code = weather.conditionCode;
  if (code === 0 || code === 1) return Sun;
  if (code === 2) return CloudSun;
  if (code === 3) return Cloud;
  if (code === 45 || code === 48) return CloudFog;
  if (code && [71, 73, 75, 77, 85, 86].includes(code)) return CloudSnow;
  if (code && [95, 96, 99].includes(code)) return Zap;
  if (code && [51, 53, 55, 56, 57, 61, 63, 65, 66, 67, 80, 81, 82].includes(code)) return CloudRain;
  if (weather.rainProbability >= 45) return CloudRain;
  if (weather.condition.toLowerCase().includes("nubl")) return Cloud;
  return Sun;
}

function currentTimeLabel() {
  return new Intl.DateTimeFormat("es-MX", {
    hour: "2-digit",
    minute: "2-digit"
  }).format(new Date());
}
