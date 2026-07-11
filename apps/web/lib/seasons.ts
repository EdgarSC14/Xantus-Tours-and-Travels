export function seasonForDate(date: string) {
  const month = Number(date.slice(5, 7));
  if ([3, 4, 5].includes(month)) return "primavera";
  if ([6, 7, 8].includes(month)) return "verano";
  if ([9, 10, 11].includes(month)) return "otono";
  return "invierno";
}

export function seasonLabel(season: string) {
  return season === "otono" ? "otoño" : season;
}
