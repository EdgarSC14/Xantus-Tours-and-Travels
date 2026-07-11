UPDATE activities SET state = 'ciudad-de-mexico' WHERE state IS NULL OR state = '';

INSERT INTO activities (
  id, provider_id, category_id, name, slug, short_description, description, state, address, borough, latitude, longitude,
  meeting_point, price_per_person, duration_minutes, minimum_age, maximum_capacity, environment, difficulty_level,
  status, average_rating, cancellation_policy
) VALUES
  ('act_toluca_cosmovitral', 'prov_xantus_seed', 'cat_arte', 'Cosmovitral y centro de Toluca', 'cosmovitral-centro-toluca', 'Vitral monumental, jardín botánico y portales históricos.', 'Recorrido por el Cosmovitral, centro histórico y dulces locales.', 'estado-de-mexico', 'Centro de Toluca', 'Toluca', 19.2925, -99.6569, 'Entrada del Cosmovitral', 640, 150, 8, 12, 'MIXED', 'EASY', 'PUBLISHED', 4.7, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_taxco_plata', 'prov_xantus_seed', 'cat_historia', 'Taxco entre plata y callejones', 'taxco-plata-callejones', 'Talleres de plata, Santa Prisca y miradores empedrados.', 'Caminata guiada por Taxco con historia minera, artesanos y miradores.', 'guerrero', 'Centro de Taxco', 'Taxco', 18.5565, -99.6051, 'Parroquia de Santa Prisca', 880, 210, 10, 10, 'MIXED', 'MEDIUM', 'PUBLISHED', 4.8, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_guanajuato_callejoneada', 'prov_xantus_seed', 'cat_cultura_popular', 'Callejoneada histórica en Guanajuato', 'callejoneada-guanajuato', 'Túneles, leyendas, música local y plazas coloniales.', 'Recorrido vespertino por callejones con historia, leyendas y música tradicional.', 'guanajuato', 'Centro de Guanajuato', 'Guanajuato', 21.019, -101.2574, 'Teatro Juárez', 760, 180, 10, 16, 'OUTDOOR', 'EASY', 'PUBLISHED', 4.8, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_hidalgo_prismas', 'prov_xantus_seed', 'cat_naturaleza', 'Prismas Basálticos y haciendas', 'prismas-basalticos-hidalgo', 'Cascadas, columnas basálticas y paisaje de Huasca.', 'Visita a Prismas Basálticos con parada en hacienda y miradores.', 'hidalgo', 'Huasca de Ocampo', 'Huasca', 20.2034, -98.5766, 'Entrada de Prismas Basálticos', 720, 210, 8, 14, 'OUTDOOR', 'EASY', 'PUBLISHED', 4.7, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_morelia_cantera', 'prov_xantus_seed', 'cat_historia', 'Morelia de cantera rosa', 'morelia-cantera-rosa', 'Catedral, acueducto, dulces y patios virreinales.', 'Paseo por el centro de Morelia con arquitectura, dulces y plazas.', 'michoacan', 'Centro de Morelia', 'Morelia', 19.7027, -101.1924, 'Catedral de Morelia', 690, 180, 8, 12, 'MIXED', 'EASY', 'PUBLISHED', 4.8, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_tepoztlan_sendero', 'prov_xantus_seed', 'cat_aventura', 'Tepoztlán mercado y sendero suave', 'tepoztlan-mercado-sendero', 'Mercado local, barrio mágico y vista al Tepozteco.', 'Recorrido por Tepoztlán con mercado, historia local y caminata ligera.', 'morelos', 'Centro de Tepoztlán', 'Tepoztlán', 18.9848, -99.0931, 'Exconvento de Tepoztlán', 680, 210, 10, 10, 'OUTDOOR', 'MEDIUM', 'PUBLISHED', 4.7, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_puebla_sabores', 'prov_xantus_seed', 'cat_gastronomia', 'Sabores de Puebla barroca', 'sabores-puebla-barroca', 'Mole, talavera, capilla del Rosario y calle de dulces.', 'Ruta gastronómica y cultural por el centro histórico de Puebla.', 'puebla', 'Centro de Puebla', 'Puebla', 19.0414, -98.2063, 'Zócalo de Puebla', 820, 210, 8, 12, 'MIXED', 'EASY', 'PUBLISHED', 4.9, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_queretaro_acueducto', 'prov_xantus_seed', 'cat_historia', 'Querétaro acueducto y casonas', 'queretaro-acueducto-casonas', 'Acueducto, plazas, casonas y café de barrio.', 'Caminata por monumentos y plazas del centro de Querétaro.', 'queretaro', 'Centro de Querétaro', 'Querétaro', 20.5888, -100.3899, 'Mirador de los Arcos', 650, 180, 8, 14, 'MIXED', 'EASY', 'PUBLISHED', 4.7, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_tlaxcala_murales', 'prov_xantus_seed', 'cat_arte', 'Murales y plazas de Tlaxcala', 'murales-plazas-tlaxcala', 'Palacio de Gobierno, murales y pan de fiesta.', 'Recorrido compacto por murales, plazas y sabores locales.', 'tlaxcala', 'Centro de Tlaxcala', 'Tlaxcala', 19.3182, -98.2375, 'Palacio de Gobierno', 560, 150, 8, 12, 'MIXED', 'EASY', 'PUBLISHED', 4.6, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_veracruz_malecon', 'prov_xantus_seed', 'cat_cultura_popular', 'Malecón de Veracruz y café', 'malecon-veracruz-cafe', 'Puerto, son jarocho, café lechero y vista al golfo.', 'Paseo por el malecón, centro histórico y café tradicional.', 'veracruz', 'Centro de Veracruz', 'Veracruz', 19.1738, -96.1342, 'Faro Venustiano Carranza', 690, 180, 8, 14, 'OUTDOOR', 'EASY', 'PUBLISHED', 4.7, 'Cancelación gratis hasta 24 horas antes.')
ON CONFLICT(id) DO UPDATE SET
  category_id = excluded.category_id,
  name = excluded.name,
  slug = excluded.slug,
  short_description = excluded.short_description,
  description = excluded.description,
  state = excluded.state,
  address = excluded.address,
  borough = excluded.borough,
  latitude = excluded.latitude,
  longitude = excluded.longitude,
  meeting_point = excluded.meeting_point,
  price_per_person = excluded.price_per_person,
  duration_minutes = excluded.duration_minutes,
  minimum_age = excluded.minimum_age,
  maximum_capacity = excluded.maximum_capacity,
  environment = excluded.environment,
  difficulty_level = excluded.difficulty_level,
  status = excluded.status,
  average_rating = excluded.average_rating,
  cancellation_policy = excluded.cancellation_policy,
  updated_at = CURRENT_TIMESTAMP;

INSERT INTO activity_images (id, activity_id, image_url, alternative_text, display_order, is_cover) VALUES
  ('img_act_toluca_cosmovitral', 'act_toluca_cosmovitral', 'https://images.unsplash.com/photo-1511818966892-d7d671e672a2?auto=format&fit=crop&w=1200&q=80', 'Vitral y jardín botánico', 0, 1),
  ('img_act_taxco_plata', 'act_taxco_plata', 'https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80', 'Calle colonial con arquitectura histórica', 0, 1),
  ('img_act_guanajuato_callejoneada', 'act_guanajuato_callejoneada', 'https://images.unsplash.com/photo-1518105779142-d975f22f1b0a?auto=format&fit=crop&w=1200&q=80', 'Callejón colorido', 0, 1),
  ('img_act_hidalgo_prismas', 'act_hidalgo_prismas', 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80', 'Paisaje natural con sendero', 0, 1),
  ('img_act_morelia_cantera', 'act_morelia_cantera', 'https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80', 'Arquitectura de cantera', 0, 1),
  ('img_act_tepoztlan_sendero', 'act_tepoztlan_sendero', 'https://images.unsplash.com/photo-1445307806294-bff7f67ff225?auto=format&fit=crop&w=1200&q=80', 'Sendero de montaña', 0, 1),
  ('img_act_puebla_sabores', 'act_puebla_sabores', 'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=1200&q=80', 'Comida tradicional mexicana', 0, 1),
  ('img_act_queretaro_acueducto', 'act_queretaro_acueducto', 'https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80', 'Arcos históricos', 0, 1),
  ('img_act_tlaxcala_murales', 'act_tlaxcala_murales', 'https://images.unsplash.com/photo-1511818966892-d7d671e672a2?auto=format&fit=crop&w=1200&q=80', 'Murales y arquitectura', 0, 1),
  ('img_act_veracruz_malecon', 'act_veracruz_malecon', 'https://images.unsplash.com/photo-1519501025264-65ba15a82390?auto=format&fit=crop&w=1200&q=80', 'Ciudad costera de noche', 0, 1)
ON CONFLICT(id) DO UPDATE SET
  image_url = excluded.image_url,
  alternative_text = excluded.alternative_text,
  display_order = excluded.display_order,
  is_cover = excluded.is_cover;

INSERT INTO activity_weather_rules (
  id, activity_id, suitable_for_rain, suitable_for_high_temperature, suitable_for_low_temperature,
  minimum_temperature, maximum_temperature, maximum_rain_probability, maximum_wind_speed, weather_tags
) VALUES
  ('weather_act_toluca_cosmovitral', 'act_toluca_cosmovitral', 1, 1, 1, NULL, NULL, 80, 40, '["arte","interior","centro"]'),
  ('weather_act_taxco_plata', 'act_taxco_plata', 1, 0, 1, NULL, 30, 60, 30, '["plata","callejones","mixto"]'),
  ('weather_act_guanajuato_callejoneada', 'act_guanajuato_callejoneada', 0, 1, 1, NULL, NULL, 45, 28, '["noche","callejones","exterior"]'),
  ('weather_act_hidalgo_prismas', 'act_hidalgo_prismas', 0, 0, 1, NULL, 28, 35, 24, '["cascada","naturaleza","exterior"]'),
  ('weather_act_morelia_cantera', 'act_morelia_cantera', 1, 1, 1, NULL, NULL, 70, 34, '["historia","centro","mixto"]'),
  ('weather_act_tepoztlan_sendero', 'act_tepoztlan_sendero', 0, 0, 1, NULL, 29, 30, 22, '["sendero","mercado","exterior"]'),
  ('weather_act_puebla_sabores', 'act_puebla_sabores', 1, 1, 1, NULL, NULL, 80, 36, '["gastronomia","mixto","historia"]'),
  ('weather_act_queretaro_acueducto', 'act_queretaro_acueducto', 1, 1, 1, NULL, NULL, 70, 34, '["historia","plazas","mixto"]'),
  ('weather_act_tlaxcala_murales', 'act_tlaxcala_murales', 1, 1, 1, NULL, NULL, 75, 34, '["arte","murales","mixto"]'),
  ('weather_act_veracruz_malecon', 'act_veracruz_malecon', 0, 0, 1, NULL, 32, 35, 26, '["puerto","cafe","exterior"]')
ON CONFLICT(activity_id) DO UPDATE SET
  suitable_for_rain = excluded.suitable_for_rain,
  suitable_for_high_temperature = excluded.suitable_for_high_temperature,
  suitable_for_low_temperature = excluded.suitable_for_low_temperature,
  minimum_temperature = excluded.minimum_temperature,
  maximum_temperature = excluded.maximum_temperature,
  maximum_rain_probability = excluded.maximum_rain_probability,
  maximum_wind_speed = excluded.maximum_wind_speed,
  weather_tags = excluded.weather_tags,
  updated_at = CURRENT_TIMESTAMP;

INSERT INTO activity_schedules (id, activity_id, start_datetime, end_datetime, maximum_capacity, status) VALUES
  ('sch_act_toluca_cosmovitral_20260727', 'act_toluca_cosmovitral', '2026-07-27T10:00:00-06:00', '2026-07-27T12:30:00-06:00', 12, 'AVAILABLE'),
  ('sch_act_taxco_plata_20260727', 'act_taxco_plata', '2026-07-27T09:00:00-06:00', '2026-07-27T12:30:00-06:00', 10, 'AVAILABLE'),
  ('sch_act_guanajuato_callejoneada_20260727', 'act_guanajuato_callejoneada', '2026-07-27T18:00:00-06:00', '2026-07-27T21:00:00-06:00', 16, 'AVAILABLE'),
  ('sch_act_hidalgo_prismas_20260727', 'act_hidalgo_prismas', '2026-07-27T08:30:00-06:00', '2026-07-27T12:00:00-06:00', 14, 'AVAILABLE'),
  ('sch_act_morelia_cantera_20260727', 'act_morelia_cantera', '2026-07-27T10:00:00-06:00', '2026-07-27T13:00:00-06:00', 12, 'AVAILABLE'),
  ('sch_act_tepoztlan_sendero_20260727', 'act_tepoztlan_sendero', '2026-07-27T08:00:00-06:00', '2026-07-27T11:30:00-06:00', 10, 'AVAILABLE'),
  ('sch_act_puebla_sabores_20260727', 'act_puebla_sabores', '2026-07-27T11:00:00-06:00', '2026-07-27T14:30:00-06:00', 12, 'AVAILABLE'),
  ('sch_act_queretaro_acueducto_20260727', 'act_queretaro_acueducto', '2026-07-27T10:00:00-06:00', '2026-07-27T13:00:00-06:00', 14, 'AVAILABLE'),
  ('sch_act_tlaxcala_murales_20260727', 'act_tlaxcala_murales', '2026-07-27T10:00:00-06:00', '2026-07-27T12:30:00-06:00', 12, 'AVAILABLE'),
  ('sch_act_veracruz_malecon_20260727', 'act_veracruz_malecon', '2026-07-27T17:00:00-06:00', '2026-07-27T20:00:00-06:00', 14, 'AVAILABLE')
ON CONFLICT(id) DO UPDATE SET
  start_datetime = excluded.start_datetime,
  end_datetime = excluded.end_datetime,
  maximum_capacity = excluded.maximum_capacity,
  status = excluded.status,
  updated_at = CURRENT_TIMESTAMP;
