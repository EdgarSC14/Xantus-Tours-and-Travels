export const LOCATIONS = [
  { key: "ciudad-de-mexico", label: "Ciudad de Mexico", latitude: 19.4326, longitude: -99.1332 },
  { key: "estado-de-mexico", label: "Estado de Mexico", latitude: 19.2925, longitude: -99.6569 },
  { key: "guerrero", label: "Guerrero", latitude: 17.5515, longitude: -99.5006 },
  { key: "guanajuato", label: "Guanajuato", latitude: 21.019, longitude: -101.2574 },
  { key: "hidalgo", label: "Hidalgo", latitude: 20.1011, longitude: -98.7591 },
  { key: "michoacan", label: "Michoacan", latitude: 19.7027, longitude: -101.1924 },
  { key: "morelos", label: "Morelos", latitude: 18.9242, longitude: -99.2216 },
  { key: "puebla", label: "Puebla", latitude: 19.0414, longitude: -98.2063 },
  { key: "queretaro", label: "Queretaro", latitude: 20.5888, longitude: -100.3899 },
  { key: "tlaxcala", label: "Tlaxcala", latitude: 19.3182, longitude: -98.2375 },
  { key: "veracruz", label: "Veracruz", latitude: 19.1738, longitude: -96.1342 }
] as const;

export type LocationKey = (typeof LOCATIONS)[number]["key"];

export function getLocation(key?: string) {
  return LOCATIONS.find((location) => location.key === key) ?? LOCATIONS[0];
}
