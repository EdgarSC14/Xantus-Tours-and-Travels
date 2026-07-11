-- Importación del Catálogo Mex-Inca 2025 a xantus-tours-travels.db
-- Generado a partir de las páginas 8-77 del PDF. Compatible con SQLite/libSQL (Turso).
-- El script es idempotente por slug: actualiza excursiones existentes del catálogo y reconstruye sus relaciones.
PRAGMA foreign_keys = ON;
BEGIN TRANSACTION;

INSERT INTO states (key, name) VALUES ('ciudad-de-mexico', 'Ciudad de México') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;
INSERT INTO states (key, name) VALUES ('estado-de-mexico', 'Estado de México') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;
INSERT INTO states (key, name) VALUES ('guerrero', 'Guerrero') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;
INSERT INTO states (key, name) VALUES ('guanajuato', 'Guanajuato') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;
INSERT INTO states (key, name) VALUES ('hidalgo', 'Hidalgo') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;
INSERT INTO states (key, name) VALUES ('michoacan', 'Michoacán') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;
INSERT INTO states (key, name) VALUES ('morelos', 'Morelos') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;
INSERT INTO states (key, name) VALUES ('puebla', 'Puebla') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;
INSERT INTO states (key, name) VALUES ('queretaro', 'Querétaro') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;
INSERT INTO states (key, name) VALUES ('tlaxcala', 'Tlaxcala') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;
INSERT INTO states (key, name) VALUES ('veracruz', 'Veracruz') ON CONFLICT(key) DO UPDATE SET name=excluded.name, updated_at=CURRENT_TIMESTAMP;

INSERT INTO excursion_activity_types (name, description, icon) VALUES ('Caminata guiada', 'Recorrido a pie acompañado por guía.', 'footprints') ON CONFLICT(name) DO UPDATE SET description=excluded.description, icon=excluded.icon;
INSERT INTO excursion_activity_types (name, description, icon) VALUES ('Degustacion', 'Prueba de alimentos o bebidas locales.', 'utensils') ON CONFLICT(name) DO UPDATE SET description=excluded.description, icon=excluded.icon;
INSERT INTO excursion_activity_types (name, description, icon) VALUES ('Fotografia', 'Paradas para fotografías y miradores.', 'camera') ON CONFLICT(name) DO UPDATE SET description=excluded.description, icon=excluded.icon;
INSERT INTO excursion_activity_types (name, description, icon) VALUES ('Historia local', 'Contexto histórico y cultural del destino.', 'landmark') ON CONFLICT(name) DO UPDATE SET description=excluded.description, icon=excluded.icon;
INSERT INTO excursion_activity_types (name, description, icon) VALUES ('Naturaleza', 'Paisajes, senderos o áreas naturales.', 'leaf') ON CONFLICT(name) DO UPDATE SET description=excluded.description, icon=excluded.icon;
INSERT INTO excursion_activity_types (name, description, icon) VALUES ('Actividad acuatica', 'Balnearios, playas, aguas termales o actividades en agua.', 'waves') ON CONFLICT(name) DO UPDATE SET description=excluded.description, icon=excluded.icon;
INSERT INTO excursion_activity_types (name, description, icon) VALUES ('Agroturismo', 'Visitas a cultivos, productores y procesos agrícolas.', 'sprout') ON CONFLICT(name) DO UPDATE SET description=excluded.description, icon=excluded.icon;
INSERT INTO excursion_activity_types (name, description, icon) VALUES ('Aventura', 'Actividad con componente de aventura o recorrido especial.', 'mountain') ON CONFLICT(name) DO UPDATE SET description=excluded.description, icon=excluded.icon;
INSERT INTO excursion_activity_types (name, description, icon) VALUES ('Observacion de fauna', 'Observación responsable de animales o fenómenos naturales.', 'binoculars') ON CONFLICT(name) DO UPDATE SET description=excluded.description, icon=excluded.icon;
INSERT INTO excursion_activity_types (name, description, icon) VALUES ('Taller artesanal', 'Taller demostrativo o práctico con artesanos.', 'palette') ON CONFLICT(name) DO UPDATE SET description=excluded.description, icon=excluded.icon;

INSERT INTO destinations (state_id, name) SELECT id, 'Centro Histórico de la Ciudad de México' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Centro Histórico de la Ciudad de México'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cantina Tío Pepe' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cantina Tío Pepe'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cantina El Gallo de Oro' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cantina El Gallo de Oro'));
INSERT INTO destinations (state_id, name) SELECT id, 'Bar Mancera' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Bar Mancera'));
INSERT INTO destinations (state_id, name) SELECT id, 'Salón España' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Salón España'));
INSERT INTO destinations (state_id, name) SELECT id, 'Ex Convento de Santo Domingo' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Ex Convento de Santo Domingo'));
INSERT INTO destinations (state_id, name) SELECT id, 'Casa de la Malinche' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Casa de la Malinche'));
INSERT INTO destinations (state_id, name) SELECT id, 'Hotel Majestic' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Hotel Majestic'));
INSERT INTO destinations (state_id, name) SELECT id, 'Templo Mayor' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Templo Mayor'));
INSERT INTO destinations (state_id, name) SELECT id, 'Iglesia de la Profesa' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Iglesia de la Profesa'));
INSERT INTO destinations (state_id, name) SELECT id, 'Casa Boker' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Casa Boker'));
INSERT INTO destinations (state_id, name) SELECT id, 'Palacio de Bellas Artes' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Palacio de Bellas Artes'));
INSERT INTO destinations (state_id, name) SELECT id, 'Palacio Postal' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Palacio Postal'));
INSERT INTO destinations (state_id, name) SELECT id, 'Palacio de Minería' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Palacio de Minería'));
INSERT INTO destinations (state_id, name) SELECT id, 'Museo Nacional de Arte' FROM states WHERE key='ciudad-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Museo Nacional de Arte'));
INSERT INTO destinations (state_id, name) SELECT id, 'El Oro' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('El Oro'));
INSERT INTO destinations (state_id, name) SELECT id, 'Presa Brockman' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Presa Brockman'));
INSERT INTO destinations (state_id, name) SELECT id, 'Malinalco' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Malinalco'));
INSERT INTO destinations (state_id, name) SELECT id, 'Metepec' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Metepec'));
INSERT INTO destinations (state_id, name) SELECT id, 'Valle de Bravo' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Valle de Bravo'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cascada Velo de Novia' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cascada Velo de Novia'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cascada Piedra del Molino' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cascada Piedra del Molino'));
INSERT INTO destinations (state_id, name) SELECT id, 'Villa del Carbón' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Villa del Carbón'));
INSERT INTO destinations (state_id, name) SELECT id, 'Presa Taxhimay' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Presa Taxhimay'));
INSERT INTO destinations (state_id, name) SELECT id, 'Teotihuacán' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Teotihuacán'));
INSERT INTO destinations (state_id, name) SELECT id, 'Santuario de la Mariposa Monarca' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Santuario de la Mariposa Monarca'));
INSERT INTO destinations (state_id, name) SELECT id, 'Grutas de Cacahuamilpa' FROM states WHERE key='guerrero' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Grutas de Cacahuamilpa'));
INSERT INTO destinations (state_id, name) SELECT id, 'Taxco' FROM states WHERE key='guerrero' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Taxco'));
INSERT INTO destinations (state_id, name) SELECT id, 'Pozas Azules de Atzala' FROM states WHERE key='guerrero' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Pozas Azules de Atzala'));
INSERT INTO destinations (state_id, name) SELECT id, 'La Gruta Spa' FROM states WHERE key='guanajuato' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('La Gruta Spa'));
INSERT INTO destinations (state_id, name) SELECT id, 'Mineral de Pozos' FROM states WHERE key='guanajuato' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Mineral de Pozos'));
INSERT INTO destinations (state_id, name) SELECT id, 'Rancho de Lavanda' FROM states WHERE key='guanajuato' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Rancho de Lavanda'));
INSERT INTO destinations (state_id, name) SELECT id, 'San Miguel de Allende' FROM states WHERE key='guanajuato' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('San Miguel de Allende'));
INSERT INTO destinations (state_id, name) SELECT id, 'Atotonilco' FROM states WHERE key='guanajuato' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Atotonilco'));
INSERT INTO destinations (state_id, name) SELECT id, 'Tepeapulco' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Tepeapulco'));
INSERT INTO destinations (state_id, name) SELECT id, 'Epazoyucan' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Epazoyucan'));
INSERT INTO destinations (state_id, name) SELECT id, 'Pachuquilla' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Pachuquilla'));
INSERT INTO destinations (state_id, name) SELECT id, 'Pachuca' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Pachuca'));
INSERT INTO destinations (state_id, name) SELECT id, 'Pacula' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Pacula'));
INSERT INTO destinations (state_id, name) SELECT id, 'Dunas Rojas de Pacula' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Dunas Rojas de Pacula'));
INSERT INTO destinations (state_id, name) SELECT id, 'El Geiser' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('El Geiser'));
INSERT INTO destinations (state_id, name) SELECT id, 'Grutas de Tolantongo' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Grutas de Tolantongo'));
INSERT INTO destinations (state_id, name) SELECT id, 'Real del Monte' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Real del Monte'));
INSERT INTO destinations (state_id, name) SELECT id, 'Prismas Basálticos' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Prismas Basálticos'));
INSERT INTO destinations (state_id, name) SELECT id, 'San Agustín Metzquititlán' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('San Agustín Metzquititlán'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cueva de la Malinche' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cueva de la Malinche'));
INSERT INTO destinations (state_id, name) SELECT id, 'Arroyo Escondido' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Arroyo Escondido'));
INSERT INTO destinations (state_id, name) SELECT id, 'Zona Arqueológica de Tula' FROM states WHERE key='hidalgo' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Zona Arqueológica de Tula'));
INSERT INTO destinations (state_id, name) SELECT id, 'Tepotzotlán' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Tepotzotlán'));
INSERT INTO destinations (state_id, name) SELECT id, 'Museo Nacional del Virreinato' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Museo Nacional del Virreinato'));
INSERT INTO destinations (state_id, name) SELECT id, 'Tlalpujahua' FROM states WHERE key='michoacan' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Tlalpujahua'));
INSERT INTO destinations (state_id, name) SELECT id, 'Mina Dos Estrellas' FROM states WHERE key='michoacan' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Mina Dos Estrellas'));
INSERT INTO destinations (state_id, name) SELECT id, 'Los Azufres Spa' FROM states WHERE key='michoacan' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Los Azufres Spa'));
INSERT INTO destinations (state_id, name) SELECT id, 'Laguna Larga' FROM states WHERE key='michoacan' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Laguna Larga'));
INSERT INTO destinations (state_id, name) SELECT id, 'Santuario de la Mariposa Monarca' FROM states WHERE key='michoacan' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Santuario de la Mariposa Monarca'));
INSERT INTO destinations (state_id, name) SELECT id, 'Angangueo' FROM states WHERE key='michoacan' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Angangueo'));
INSERT INTO destinations (state_id, name) SELECT id, 'Balneario Los Manantiales' FROM states WHERE key='morelos' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Balneario Los Manantiales'));
INSERT INTO destinations (state_id, name) SELECT id, 'Yecapixtla' FROM states WHERE key='morelos' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Yecapixtla'));
INSERT INTO destinations (state_id, name) SELECT id, 'Hacienda Arrocera Buenavista' FROM states WHERE key='morelos' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Hacienda Arrocera Buenavista'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cuautla' FROM states WHERE key='morelos' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cuautla'));
INSERT INTO destinations (state_id, name) SELECT id, 'Las Estacas' FROM states WHERE key='morelos' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Las Estacas'));
INSERT INTO destinations (state_id, name) SELECT id, 'Jardines de México' FROM states WHERE key='morelos' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Jardines de México'));
INSERT INTO destinations (state_id, name) SELECT id, 'Hacienda Vista Hermosa' FROM states WHERE key='morelos' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Hacienda Vista Hermosa'));
INSERT INTO destinations (state_id, name) SELECT id, 'Tepoztlán' FROM states WHERE key='morelos' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Tepoztlán'));
INSERT INTO destinations (state_id, name) SELECT id, 'Tlayacapan' FROM states WHERE key='morelos' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Tlayacapan'));
INSERT INTO destinations (state_id, name) SELECT id, 'Chignahuapan' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Chignahuapan'));
INSERT INTO destinations (state_id, name) SELECT id, 'Aguas Termales de Chignahuapan' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Aguas Termales de Chignahuapan'));
INSERT INTO destinations (state_id, name) SELECT id, 'Africam Safari' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Africam Safari'));
INSERT INTO destinations (state_id, name) SELECT id, 'Val''Quirico' FROM states WHERE key='tlaxcala' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Val''Quirico'));
INSERT INTO destinations (state_id, name) SELECT id, 'Atlixco' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Atlixco'));
INSERT INTO destinations (state_id, name) SELECT id, 'Chipilo' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Chipilo'));
INSERT INTO destinations (state_id, name) SELECT id, 'Jardín Mágico' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Jardín Mágico'));
INSERT INTO destinations (state_id, name) SELECT id, 'Honey' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Honey'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cascadas Paraíso' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cascadas Paraíso'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cascadas Tulimán' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cascadas Tulimán'));
INSERT INTO destinations (state_id, name) SELECT id, 'Salto de Quetzalapan' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Salto de Quetzalapan'));
INSERT INTO destinations (state_id, name) SELECT id, 'San Martín Texmelucan' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('San Martín Texmelucan'));
INSERT INTO destinations (state_id, name) SELECT id, 'Hacienda San Cristóbal Polaxtla' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Hacienda San Cristóbal Polaxtla'));
INSERT INTO destinations (state_id, name) SELECT id, 'San Nicolás de los Ranchos' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('San Nicolás de los Ranchos'));
INSERT INTO destinations (state_id, name) SELECT id, 'Santiago Xalitzintla' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Santiago Xalitzintla'));
INSERT INTO destinations (state_id, name) SELECT id, 'Laguna de Aljojuca' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Laguna de Aljojuca'));
INSERT INTO destinations (state_id, name) SELECT id, 'Laguna de Alchichica' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Laguna de Alchichica'));
INSERT INTO destinations (state_id, name) SELECT id, 'Perote' FROM states WHERE key='veracruz' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Perote'));
INSERT INTO destinations (state_id, name) SELECT id, 'Fortaleza de San Carlos' FROM states WHERE key='veracruz' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Fortaleza de San Carlos'));
INSERT INTO destinations (state_id, name) SELECT id, 'Ex Hacienda de Chautla' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Ex Hacienda de Chautla'));
INSERT INTO destinations (state_id, name) SELECT id, 'Huauchinango' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Huauchinango'));
INSERT INTO destinations (state_id, name) SELECT id, 'Presa Tenango de las Flores' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Presa Tenango de las Flores'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cráter de San Miguel Tecuitlapa' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cráter de San Miguel Tecuitlapa'));
INSERT INTO destinations (state_id, name) SELECT id, 'Hacienda Tepetlcalli' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Hacienda Tepetlcalli'));
INSERT INTO destinations (state_id, name) SELECT id, 'Puebla' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Puebla'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cholula' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cholula'));
INSERT INTO destinations (state_id, name) SELECT id, 'Huejotzingo' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Huejotzingo'));
INSERT INTO destinations (state_id, name) SELECT id, 'Fuertes de Loreto y Guadalupe' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Fuertes de Loreto y Guadalupe'));
INSERT INTO destinations (state_id, name) SELECT id, 'Túneles de Xanenetla' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Túneles de Xanenetla'));
INSERT INTO destinations (state_id, name) SELECT id, 'Museo Internacional del Barroco' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Museo Internacional del Barroco'));
INSERT INTO destinations (state_id, name) SELECT id, 'Xicotepec de Juárez' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Xicotepec de Juárez'));
INSERT INTO destinations (state_id, name) SELECT id, 'Zacatlán' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Zacatlán'));
INSERT INTO destinations (state_id, name) SELECT id, 'Valle de Piedras Encimadas' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Valle de Piedras Encimadas'));
INSERT INTO destinations (state_id, name) SELECT id, 'Amealco de Bonfil' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Amealco de Bonfil'));
INSERT INTO destinations (state_id, name) SELECT id, 'San Ildefonso Tultepec' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('San Ildefonso Tultepec'));
INSERT INTO destinations (state_id, name) SELECT id, 'Santiago Mezquititlán' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Santiago Mezquititlán'));
INSERT INTO destinations (state_id, name) SELECT id, 'Aculco' FROM states WHERE key='estado-de-mexico' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Aculco'));
INSERT INTO destinations (state_id, name) SELECT id, 'San Juan del Río' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('San Juan del Río'));
INSERT INTO destinations (state_id, name) SELECT id, 'La Trinidad' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('La Trinidad'));
INSERT INTO destinations (state_id, name) SELECT id, 'Tequisquiapan' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Tequisquiapan'));
INSERT INTO destinations (state_id, name) SELECT id, 'Bernal' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Bernal'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cava de Quesos' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cava de Quesos'));
INSERT INTO destinations (state_id, name) SELECT id, 'Freixenet México' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Freixenet México'));
INSERT INTO destinations (state_id, name) SELECT id, 'Quesos Bocanegra' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Quesos Bocanegra'));
INSERT INTO destinations (state_id, name) SELECT id, 'Freixenet México - Sala Vivé' FROM states WHERE key='queretaro' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Freixenet México - Sala Vivé'));
INSERT INTO destinations (state_id, name) SELECT id, 'Tlaxcala' FROM states WHERE key='tlaxcala' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Tlaxcala'));
INSERT INTO destinations (state_id, name) SELECT id, 'Tlaxco' FROM states WHERE key='tlaxcala' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Tlaxco'));
INSERT INTO destinations (state_id, name) SELECT id, 'Barca de la Fe' FROM states WHERE key='tlaxcala' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Barca de la Fe'));
INSERT INTO destinations (state_id, name) SELECT id, 'Minas de Tiza' FROM states WHERE key='tlaxcala' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Minas de Tiza'));
INSERT INTO destinations (state_id, name) SELECT id, 'Cacaxtla' FROM states WHERE key='tlaxcala' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Cacaxtla'));
INSERT INTO destinations (state_id, name) SELECT id, 'Basílica de Ocotlán' FROM states WHERE key='tlaxcala' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Basílica de Ocotlán'));
INSERT INTO destinations (state_id, name) SELECT id, 'Rancho de Lavanda San Martín' FROM states WHERE key='puebla' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Rancho de Lavanda San Martín'));
INSERT INTO destinations (state_id, name) SELECT id, 'Hacienda Santa Cruz Tepozontitla' FROM states WHERE key='tlaxcala' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Hacienda Santa Cruz Tepozontitla'));
INSERT INTO destinations (state_id, name) SELECT id, 'Santuario de las Luciérnagas' FROM states WHERE key='tlaxcala' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Santuario de las Luciérnagas'));
INSERT INTO destinations (state_id, name) SELECT id, 'Tuxpan' FROM states WHERE key='veracruz' AND NOT EXISTS (SELECT 1 FROM destinations d WHERE d.state_id=states.id AND lower(d.name)=lower('Tuxpan'));


-- Página 8: Recorrido de Cantinas
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='ciudad-de-mexico'), 'Recorrido de Cantinas', 'Cita a las 12:45 para empezar nuestro recorrido a las 13:00 hrs. frente al Palacio de Bellas Artes, donde nuestro guia les narrará la historia de cada una de las cantinas visitadas, así como de hechos, anécdotas y sucesos históricos que pasaron en cada una de ellas, así como los personajes importantes que solían visitarlas.

Visitamos la cantina la cantina el Tío Pepe, fundada en 1869 y famosa por ser el lugar de reunión de la banda del "auto gris".

Continuamos nuestro recorrido por las calles del Centro Histórico, hasta llegar a la esquina de Venustiano Carranza y Bolívar donde visitaremos una de las cantinas más antiguas de la ciudad, El Gallo de Oro, fundada en el siglo XIX cantina para que durante mucho tiempo fue frecuentada por los banqueros de la Ciudad de México.

En el Gallo de Oro tendremos una botana (Snack incluido que consta de una Chapata) para acompañar nuestras bebidas.

Continuaremos al Bar Macera, esta cantina ubicada en el Centro Histórico de la Ciudad de México es uno de esos lugares que se quedan en la memoria de quien lo visita gracias a su elegancia y sus multiples detalles en caoba que le dan un aíre de sofisticación que pocas veces se puede ver en nuevas aperturas. Un antiguo edificio del siglo XIX alberga este mítico bar que cuenta con detalles que captarán tu atención desde el primer momento, como los muebles y vestiduras de caoba, los techos altos, los candelabros y un vistoso vitral.

Por ultimo visitaremos el la cantina el Salon España que fue fundada por refugiados españoles en 1925, quienes fueron los que le dieron el nombre. Aun se pueden ver algunos rasgos de aquel entonces, como cuadros y objetos de tauromaquia y por supuesto la arquitectura del lugar. Pero desde hace años la familia Asencio se han encargado de atenderlo y darle ese toque de esencia mexicana con algunos carteles de la era dorada del cine nacional y una valiosa colección de fotos de la revolución.', 'Tour Peatonal diurno', 'Básico', 549, 549, '13:00', 'Frente al Palacio de Bellas Artes', NULL, NULL, NULL, NULL, 'recorrido-de-cantinas', 0, 'Activo', 'Salidas 2025: Feb 15; Mar 8; Abr 12; May 24; Jun 21; Ago 9; Sept 13; Oct 11; Nov 8; Dic 13 | No incluye bebidas ni propinas. Se solicita el consumo mínimo de una bebida (botella de agua, refresco o lo que acostumbre a beber) en cada una de las cantinas, por el uso de sus instalaciones. | Fuente: Catálogo Mex-Inca 2025, página 8.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-de-cantinas');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-de-cantinas');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-de-cantinas');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-de-cantinas');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Centro Histórico de la Ciudad de México') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Cantina Tío Pepe') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Cantina El Gallo de Oro') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), d.id, 4 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Bar Mancera') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), d.id, 5 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Salón España') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), id, 3 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), 'Recorrido peatonal guiado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), 'Snack (Chapata en la cantina Gallo de Oro)');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), 'Bebida mínima en cada cantina', NULL, NULL, 1, 'El consumo mínimo es obligatorio; monto no especificado.');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-de-cantinas'), 'Propinas', NULL, NULL, 0, NULL);

-- Página 9: Recorrido de Leyendas
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='ciudad-de-mexico'), 'Recorrido de Leyendas', 'Recorrido peatonal donde conocerá una selección de leyendas y consejas populares citadinas que son parte de nuestro acervo cultural patrimonial, tangible e intangible recorriendo por sitios e inmuebles donde estás ocurrieron.

Iniciamos nuestro recorrido peatonal a las 19:00 hrs. por las calles del indio triste que comprenden las calles de Correo Mayor, Moneda y Guatemala. Continuamos nuestro recorrido hacia la casa del capitán Juan de Chavarría, hoy edificio de la Sociedad Mutualidad El Seguro del Maestro, ubicado en la calle de Justo Sierra y Correo mayor.

Posteriormente nos dirigimos al ex convento de santo domingo, para ubicarnos en el atrio del inmueble y conocer sobre la leyenda de la Mujer Herrada, esto en la calle de Brasil y Belisario Domínguez. Después continuamos a la casa de la Malinche, ubicada en la calle de Cuba y Brasil. Posteriormente nos dirigimos al ex convento de la concepción, ubicado en Belisario Domínguez.

Por último, disfrutaremos de una agradable cena de 4 tiempos en el Restaurante "La Terraza" del Hotel Majestic acompañado de un maravilloso personaje de la historia de México, el cual habla en primera persona trasladándonos a esos maravillosos momentos en los que fue parte de la historia de nuestro país, dicho personaje puede ser: Carlota de Bélgica, Frida Kahlo, Maximiliano de Habsburgo, Benito Juárez, Pancho Villa, entre otros.

Fin de los servicios entre 22:30 y 22:45 hrs.', 'Tour Peatonal Nocturno', 'Básico', 749, 749, '19:00', 'Calles del Centro Histórico de la Ciudad de México', NULL, NULL, NULL, NULL, 'recorrido-de-leyendas', 0, 'Activo', 'Salidas 2025: Mar 15; May 3; Jul 26; Oct 18, 25 | Fuente: Catálogo Mex-Inca 2025, página 9.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-de-leyendas');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-de-leyendas');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-de-leyendas');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-de-leyendas');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-leyendas'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Centro Histórico de la Ciudad de México') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-leyendas'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Ex Convento de Santo Domingo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-leyendas'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Casa de la Malinche') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-leyendas'), d.id, 4 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Hotel Majestic') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-leyendas'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-de-leyendas'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-de-leyendas'), 'Recorrido peatonal guiado y narrado por un historiador');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-de-leyendas'), 'Cena en hotel Catedral');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-de-leyendas'), 'Representación actor profesional caracterizado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-de-leyendas'), 'Impuesto');

-- Página 10: Tour de Terror, Crímenes y misterios de la CDMX
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='ciudad-de-mexico'), 'Tour de Terror, Crímenes y misterios de la CDMX', 'Cita a las 18:40 hrs en República de Guatemala 32, Centro Histórico de la Cdad. de México Frente a la Cantina La Casa de las Sirenas, para iniciar nuestro Tour Peatonal a las 19:00 hrs.

Junto con nuestro Historiador comenzaremos el recorrido sobre Templo mayor para hablar de la ejecución de los famosos Conquistadores Ávila.

Avanzaremos por Calle Donceles para hablar de una historia de Codicia y Crueldad por el asesinato de Joaquín Dongo y sus dependientes en el año 1789.

Avanzaremos en el recorrido para llegar a Iglesia de la Profesa donde conoceremos sobre el asesinato del Padre segura un hecho que aconteció en el año 1743 durante el Virreinato de la Nueva España

Continuaremos nuestro recorrido para hablar sobre una historia de muerte y diamantes en el asalto y crimen en la Joyería Brillanti que sucedió en 1891 en el entonces conocido distrito San Francisco-Plateros actualmente sede el Museo del Estanquillo.

Seguiremos nuestra noche de historias de crímenes a la Casa Boker antigua sede del Hotel de la Gran sociedad en donde fue asesinado Don Juan de Dios Cañedo en 1850.

Por último, avanzaremos a la cantina el gallo de Oro donde hablaremos del Primer asesino serial mexicano capturado EL CHALEQUERO, asesino que fue conocido como El destripador mexicano comparándolo con el mismo Jack “El destripador”, de Londres, ya que fue capturado en año 1888, mismo año que en Londres Jack el Destripador hacía de las suyas en las calles del barrio de Whitechapel', 'Tour Peatonal Nocturno', 'Básico', NULL, NULL, '19:00', 'República de Guatemala 32, Centro Histórico, frente a la Cantina La Casa de las Sirenas', NULL, NULL, NULL, NULL, 'tour-de-terror-crimenes-y-misterios-de-la-cdmx', 0, 'Privado', 'Salidas 2025: Salidas programadas en servicio privado | Fuente: Catálogo Mex-Inca 2025, página 10.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Centro Histórico de la Ciudad de México') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Templo Mayor') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Iglesia de la Profesa') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx'), d.id, 4 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Casa Boker') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx'), d.id, 5 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Cantina El Gallo de Oro') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx'), 'Recorrido peatonal con historiador');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx'), 'Snack (Chapata en la cantina Gallo de Oro)');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tour-de-terror-crimenes-y-misterios-de-la-cdmx'), 'Coordinador de Grupo');

-- Página 11: Recorrido por los Palacios de Don Porfirio
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='ciudad-de-mexico'), 'Recorrido por los Palacios de Don Porfirio', 'Iniciamos nuestro recorrido a las 12:00 hrs. en la explanada del Palacio de Bellas Artes.

Primeramente, visitamos el Palacio de Bellas Artes el cual es la máxima casa de la expresión de la cultura del país, considerado el teatro lírico más relevante de México, y el centro más importante dedicado a las bellas artes en todas sus manifestaciones.

Posteriormente visitaremos el Palacio Postal conocido también como la Quinta Casa de Correos, es uno de los edificios más emblemáticos levantados a comienzos del siglo XX como uno de los símbolos del Porfiriato que mostraban el desarrollo y progreso de los mexicanos que se había alcanzado en ese momento.

Después visitamos el Palacio de Minería el cual constituye la obra maestra del neoclasicismo en América, planeado y construido de 1797 a 1813 por el escultor y arquitecto valenciano Manuel Tolsá para albergar al Real Seminario de Minería, a fin de formar académicos especialistas en la explotación de minas.

Continuamos con la visita al MUNAL (Museo Nacional de Arte) el cual colecciona, conserva, exhibe, interpreta y comunica el arte mexicano producido entre el siglo XVI y la primera mitad del siglo XX.

Por último, tendremos un Snack (Chapata en la cantina Gallo de Oro)', 'Tour Peatonal diurno', 'Básico', 549, 549, '12:00', 'Explanada del Palacio de Bellas Artes', NULL, NULL, NULL, NULL, 'recorrido-por-los-palacios-de-don-porfirio', 0, 'Activo', 'Salidas 2025: Feb 23; Mar 30; May 4; Jun 15; Jul 27; Sept 14; Oct 26; Dic 21 | El encabezado indica 19:00, pero el itinerario señala inicio a las 12:00; se guardó 12:00 como hora de salida. | Fuente: Catálogo Mex-Inca 2025, página 11.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Palacio de Bellas Artes') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Palacio Postal') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Palacio de Minería') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio'), d.id, 4 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='ciudad-de-mexico' AND lower(d.name)=lower('Museo Nacional de Arte') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio'), 'Recorrido peatonal guiado y narrado por un historiador');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio'), 'Snack (Chapata en la cantina Gallo de Oro)');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='recorrido-por-los-palacios-de-don-porfirio'), 'Impuestos');

-- Página 12: El Oro y Presa Brockman
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='estado-de-mexico'), 'El Oro y Presa Brockman', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia El Oro, ubicada en el norte del Estado de México. Gozo de enorme fama en los años circundantes a 1900 por su riqueza minera que le hizo merecedora del nombre que hoy usa.

Iniciaremos nuestro recorrido con la visita al Palacio Municipal, construido a finales del siglo XX con marcada influencia europea, para apreciar las pinturas murales con influencia de estilos neoclásicos y art Nouveau, el Salón de Cabildos, continuaremos al Teatro Juárez una joya de estilo Neoclásico francés y bello exponente de este estilo en su fachada y art Nouveau son su ornamentación en su interior.

Conoceremos también la Iglesia Santa María de Guadalupe.

Visitaremos la antigua estación del tren, la cual conserva su fisionomía arquitectónica de finales del siglo XIX.

Tiempo libre para disfrutar de este maravilloso lugar.

Continuación a la presa Brookman y tiempo para disfrutar de este lugar.

18:00 hrs. regreso a la Ciudad de México.', 'Tour en Ciudad', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'el-oro-y-presa-brockman', 0, 'Activo', 'Salidas 2025: Feb 15; May 11; Ago 10; Nov 9 | Nota: no incluye admisión, al teatro, al palacio municipal y al tiro norte, cada uno cuesta $15 pesos | Fuente: Catálogo Mex-Inca 2025, página 12.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('El Oro') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Presa Brockman') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), 'Guía');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), 'Admisión al Teatro Juárez', 15, 15, 0, 'Tarifa informativa.');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), 'Admisión al Palacio Municipal', 15, 15, 0, 'Tarifa informativa.');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='el-oro-y-presa-brockman'), 'Admisión al Tiro Norte', 15, 15, 0, 'Tarifa informativa.');

-- Página 13: Malinalco y Metepec
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='estado-de-mexico'), 'Malinalco y Metepec', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Malinalco localizado en la parte sur del Estado de México.

Llegada aproximada a las 11:00 hrs. a Malinalco Lugar de la flor del zacate considerado pueblo mágico y caracterizado por su exuberante vegetación.

Visitaremos la Zona Arqueológica “Cuauhtinchán” ubicada en el Cerro de los Ídolos, para arribar a este sitio tendremos que subir 420 escalones y descansos, admiraremos su templo principal caracterizado por ser monolítico, edificado por los aztecas ya que antiguamente se utilizaba como templo de iniciación de los guerreros que comenzaban una nueva etapa en su vida como caballeros águila.

Visita panorámica al Exconvento Agustino que data de 1543, las pinturas murales que decoran el claustro son originales del siglo XVI y fueron pintadas por artistas indígenas locales, bajo la dirección de los frailes agustinos.

A las 12:30 hrs traslado a Metepec, llegada a las 14:00 hrs y se brindará tiempo para comer.

Posteriormente visitaremos el museo del barro que alberga una colección de piezas de barro de Metepec y de los principales estados alfareros del país, también exhibe piezas ganadoras del Concurso Nacional de Alfarería Árbol de la Vida, en ruta veremos de manera panorámica la Capilla del cerrito.

Por último, tendremos tiempo libre para compra de artesanías en el Centro Artesanal de Metepec.

A las 18:00 hrs. regreso a la Ciudad de México.18:00 hrs. regreso a la Ciudad de México.', 'Ecoturismo', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'malinalco-y-metepec', 0, 'Activo', 'Salidas 2025: May 18; Oct 19 | Fuente: Catálogo Mex-Inca 2025, página 13.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='malinalco-y-metepec');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='malinalco-y-metepec');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='malinalco-y-metepec');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='malinalco-y-metepec');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='malinalco-y-metepec'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Malinalco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='malinalco-y-metepec'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Metepec') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='malinalco-y-metepec'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='malinalco-y-metepec'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='malinalco-y-metepec'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='malinalco-y-metepec'), 'Visitas guiadas');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='malinalco-y-metepec'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='malinalco-y-metepec'), 'Impuestos');

-- Página 14: Valle de Bravo
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='estado-de-mexico'), 'Valle de Bravo', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia el Estado de México en donde visitaremos el municipio de Valle de Bravo.

10:30 hrs. Arribo a la casa de oración Maranatha la cual significa Ven Señor, construida en los años 70s a cargo de los monjes carmelitas este centro, considerado espiritual y de retiro, invita a la meditación y conocimiento personal a través del silencio. Posteriormente visita a la cascada Velo de Novia ubicada en pleno bosque, apreciaremos la vista desde el mirador, las personas que lo deseen bajo su propio riesgo podrán bajar al río y disfrutar de la vegetación, continuación a la cascada piedra del molino, tiempo libre para disfrutar del lugar.

Posteriormente traslado al centro de Valle de Bravo donde se tendrá la tarde libre para compra de artesanías, visitar la Iglesia donde se encuentra el Cristo negro, el ahuehuete donde según cuenta la historia se fundó este maravilloso pueblo, o también de actividades que se pueden realizar en este Pueblo Mágico como Paseo en Yate.

18:00 hrs. Regreso a la ciudad de México.', 'Ecoturismo', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'valle-de-bravo', 0, 'Activo', 'Salidas 2025: May 11; Jul 20; Sept 27 | Fuente: Catálogo Mex-Inca 2025, página 14.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valle-de-bravo');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valle-de-bravo');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valle-de-bravo');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valle-de-bravo');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valle-de-bravo'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Valle de Bravo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valle-de-bravo'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Cascada Velo de Novia') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valle-de-bravo'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Cascada Piedra del Molino') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valle-de-bravo'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valle-de-bravo'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valle-de-bravo'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valle-de-bravo'), 'Guía');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valle-de-bravo'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valle-de-bravo'), 'Impuestos');

-- Página 15: Villa del Carbón y Presa Taxhimay
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='estado-de-mexico'), 'Villa del Carbón y Presa Taxhimay', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Villa del carbón en el estado de México.

Iniciaremos nuestro recorrido con la visita a la Presa Taxhimay lugar donde se estableció el pueblo San Luis de las Peras. Se fundó en 1536, de origen otomí y uno de los más antiguos de México. En 1934, uno de los desapareció bajo el agua. Aquí realizaremos un paseo en lancha para conocer le belleza de esta presa, en los meses en los que el nivel del agua sube, lo único que se aprecia del antiguo pueblo es la torre de la Parroquia de San Luis Rey de Francia y la cúpula de la Iglesia del Cristo del Quejido.

Al termino traslado al centro de Villa del Carbón, rodeado de montañas y frondosa vegetación, el ambiente tranquilo y colonial de este Pueblo Mágico te invitará a pasear por sus calles empedradas y techos de teja roja. Visitaremos La iglesia de la Virgen de la peña de Francia, el museo de la casa del Recuerdo, la Casa de la Cultura y a tienda de rompopes.

Tarde libre para la comida (no incluida) y compra de artesanías, destaca el trabajo en piel.

A las 18:00 hrs. regreso a la Ciudad de México.', 'Tour en Ciudad', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'villa-del-carbon-y-presa-taxhimay', 0, 'Activo', 'Salidas 2025: 11 abril, Oct 5 | No incluye admisiones, considerar: Paseo en lancha cuesta $90 pesos, casa de del recuerdo de Ofe, costo $20 | Fuente: Catálogo Mex-Inca 2025, página 15.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Villa del Carbón') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Presa Taxhimay') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay'), 'Guía');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay'), 'Paseo en lancha en Presa Taxhimay', 90, 90, 0, NULL);
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='villa-del-carbon-y-presa-taxhimay'), 'Casa del Recuerdo de Ofe', 20, 20, 0, NULL);

-- Página 16: Vuelo en Globo en Teotihuacán
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='estado-de-mexico'), 'Vuelo en Globo en Teotihuacán', 'Cita 04:50 hrs en Calle Florencia 70, esquina con Liverpool, para salir a las 5:00 hrs rumbo a Teotihuacan.

Nos trasladarnos al Globo puerto de Teotihuacan donde se realizará vuelo en globo sobrevolando la Ciudad de los Dioses.

A la llegada se tendrá un coffee break en la espera de la asignación del Globo. Se realizará el Vuelo en globo y al termino se tendrá brindis representativo y la entrega de certificado de vuelo.

A las 9:00 hrs traslado al restaurante donde tendrá desayuno.

A las 10:30 hrs se visitará un centro artesanal, en donde podrá adquirir artesanías mexicanas de la más alta calidad.

A las 11:00 hrs continuación a la ZA de Teotihuacan (Admisión no incluida) conjunto arqueológico al norte del estado de México conocido por ser una de las mayores ciudades prehispánicas de Mesoamérica, se tendrá tiempo libre para poder visitar la Calzada de los Muertos, La Ciudadela y el Complejo arquitectónico Pirámide del Sol y Plaza de la Luna.

A las 13:00 hrs traslado a la CDMX.

Fin de servicios', 'Aventura', 'Básico', 3949, NULL, '05:00', 'Calle Florencia 70, esquina con Liverpool', NULL, NULL, NULL, NULL, 'vuelo-en-globo-en-teotihuacan', 0, 'Activo', 'Salidas 2025: Mar 22; May 10; Sept 20 | No incluye admisión a la ZA de Teotihuacan, considerar $100 por persona. | Fuente: Catálogo Mex-Inca 2025, página 16.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Teotihuacán') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), id, 1 FROM excursion_activity_types WHERE name='Aventura';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), id, 2 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), 'Transportación redonda');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), 'Recepción en globo puerto con Coffe break');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), 'Experiencia de Vuelo en globo, vuelo de 40 minutos');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), 'Brindis representativo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), '1 desayuno buffet, después del vuelo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), 'Certificado de Vuelo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), 'Seguro durante el vuelo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='vuelo-en-globo-en-teotihuacan'), 'Admisión a la Zona Arqueológica de Teotihuacán', 100, 100, 0, NULL);

-- Página 17: Mariposa Monarca y Valle de Bravo
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='estado-de-mexico'), 'Mariposa Monarca y Valle de Bravo', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia El Santuario Piedra Herrada en donde se aloja la Mariposa Monarca en el invierno, para su reproducción y sobrevivencia. El acceso al santuario es una subida de por lo menos 2 km en terracería, se recomienda llevar calzado cerrado, adecuado para caminatas y ropa cómoda, fresca, y abrigadora.

A continuación, visita al Pueblo Mágico de Valle de Bravo, tiempo libre para compra de artesanías o para visita a la Iglesia principal, conocer el Cristo negro o el ahuehuete donde según cuenta la historia se fundó este maravilloso pueblo.

A las 18:00 hrs. regreso a la ciudad de México.

Fin de los servicios.', 'Ecoturismo', 'Medio-Alto', 789, 789, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'mariposa-monarca-y-valle-de-bravo', 0, 'Activo', 'Salidas 2025: Ene 4,12, 18, 26; Feb 1, 9, 15, 23; Mar 1; Dic 6 | No Incluye Admisión al Santuario de Mariposa Monarca, considerar $150 por adulto y $100 menor | Fuente: Catálogo Mex-Inca 2025, página 17.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Santuario de la Mariposa Monarca') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Valle de Bravo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo'), id, 3 FROM excursion_activity_types WHERE name='Observacion de fauna';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='mariposa-monarca-y-valle-de-bravo'), 'Admisión al Santuario de la Mariposa Monarca', 150, 100, 0, NULL);

-- Página 18: Grutas de Cacahuamilpa y Taxco
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='guerrero'), 'Grutas de Cacahuamilpa y Taxco', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs. hacia las Grutas de Cacahuamilpa.

Llegada aproximada a las 10:30 hrs. Esta área natural protegida de México está situada en la vertiente oriental de la sierra Madre del Sur, en el estado de Guerrero.

Dentro de la gruta se recorrerá aproximadamente 2 km del túnel que tiene cavidades amplias con iluminación artificial, donde veremos las formaciones calizas que cuelgan de su techo, estalactitas y las que se ascienden del suelo, estalagmitas. Estas formaciones naturales forman caras, rostros y figuras.

Continuación al Pueblo mágico de Taxco, el centro minero más antiguo del continente, conocido por sus minas de plata. Se visitará un taller de artesanos plateros para conocer el trabajo de joyería en plata.

Posteriormente se visitará el centro del pueblo mágico iniciando desde el monumento al Minero, pasando por el exconvento de San Bernardino y el templo de Santa Prisca.

Tiempo para comer (no incluido).

A las 17:00 hrs. regreso a la ciudad de México.', 'Ecoturismo', 'Básico', 879, 879, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'grutas-de-cacahuamilpa-y-taxco', 0, 'Activo', 'Salidas 2025: Mar 1; May 24; Jul 26; Oct 11 | No incluye la admisión al Parque Nacional Grutas de Cacahuamilpa Favor de considerar 150 pesos por adulto | Fuente: Catálogo Mex-Inca 2025, página 18.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='guerrero' AND lower(d.name)=lower('Grutas de Cacahuamilpa') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='guerrero' AND lower(d.name)=lower('Taxco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco'), 'Recorrido Guiado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='grutas-de-cacahuamilpa-y-taxco'), 'Admisión al Parque Nacional Grutas de Cacahuamilpa', 150, NULL, 0, NULL);

-- Página 19: Taxco y Pozas Azules
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='guerrero'), 'Taxco y Pozas Azules', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs. hacia Pozas Azules.

Llegada a las pozas donde podremos tener un tiempo libre para disfrutar de esta maravilla natural. Se recomienda llevar traje de baño, toalla y ropa de cambio.

Este balneario natural se localiza en la Comunidad de Atzala (perteneciente al Municipio de Taxco de Alarcón) sobre la Carretera rumbo a Ixcateopan de Cuauhtémoc, El principal atractivo es el arroyo de aguas cristalinas que al pasar por la comunidad forman una amplia variedad y cantidad de pozas, cuyas aguas, en conjunto con la vegetación y el lecho rocoso, hacen que tornen de un azul cristalino. Es un lugar ideal para disfrutar de un día de campo.

A la hora indicada abordaremos a la unidad para dirigirnos al pueblo mágico de Taxco, el centro minero más antiguo del continente, conocido por sus minas de plata. Se visitará un taller de artesanos plateros para conocer el trabajo de joyería en plata.

Posteriormente se visitará el centro del pueblo mágico iniciando desde el monumento al Minero, pasando por el exconvento de San Bernardino y el templo de Santa Prisca.

Tiempo para comer (no incluido).

A las 17:30 hrs. regreso a la ciudad de México.', 'Ecoturismo', 'Básico', 879, 879, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'taxco-y-pozas-azules', 0, 'Activo', 'Salidas 2025: Ene 18; Abr 5; Jun 7; Ago 2; Nov 8 | Notas: No incluye admisiones, Considerar 120 pesos por persona | Fuente: Catálogo Mex-Inca 2025, página 19.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='guerrero' AND lower(d.name)=lower('Pozas Azules de Atzala') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='guerrero' AND lower(d.name)=lower('Taxco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules'), 'Guía');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='taxco-y-pozas-azules'), 'Admisiones del recorrido', 120, 120, 0, 'Monto indicado por persona.');

-- Página 20: La Gruta Spa
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='guanajuato'), 'La Gruta Spa', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs hacia San Miguel de Allende en el estado de Guanajuato.

Llegada aproximada a las 11:00hrs al balneario La Gruta SPA, es el lugar ideal para descansar y olvidarte del estrés, este espacio cuenta con piscinas de aguas termales, áreas verdes y un spa donde podrás recibir servicios de relajación como reflexología aromaterapia y masajes. Se dará tiempo libre para disfrutar de las instalaciones del balneario.

A las 15:30 hrs continuación a San Miguel de Allende Ciudad Patrimonio de la humanidad declarado por la Unesco y se tendrá tiempo libre para conocer El jardín principal, la parroquia de San Miguel Arcángel, el Museo Allende y el centro cultural el Nigromante.

A las 17:00 hrs regreso a la Ciudad de México.', 'Actividades acuáticas', 'Básico', 879, 879, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'la-gruta-spa', 0, 'Activo', 'Salidas 2025: Mar 23; May 18; Ago 24; Dic 14 | No incluye la admisión, esta tiene un costo de 250 pesos y se paga al llegar al balneario. | Fuente: Catálogo Mex-Inca 2025, página 20.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='la-gruta-spa');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='la-gruta-spa');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='la-gruta-spa');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='la-gruta-spa');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='la-gruta-spa'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='guanajuato' AND lower(d.name)=lower('La Gruta Spa') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='la-gruta-spa'), id, 1 FROM excursion_activity_types WHERE name='Actividad acuatica';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='la-gruta-spa'), id, 2 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='la-gruta-spa'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='la-gruta-spa'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='la-gruta-spa'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='la-gruta-spa'), 'Admisión a La Gruta Spa', 250, 250, 0, NULL);

-- Página 21: Mineral de Pozos y Campo de Lavanda
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='guanajuato'), 'Mineral de Pozos y Campo de Lavanda', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs rumbo al Rancho de las Barrancas de Lavanda (entrada no incluida) donde conocerán la producción y secado de los diferentes tipos de esta flor, te atrapará con sus encantadores aromas, podrás recorrer el lugar caminando en grandes extensiones de cultivos alimenticios y coloridas flores como los campos de lavanda.

Continuamos hacia el pueblo fantasma Mineral de Pozos donde nos transporta el pasado descubriendo y reviviendo maravillosas épocas de opulencia durante el Porfiriato. Aún se pueden apreciar las señoriales haciendas y minas actualmente reducidas a ruinas después de la Revolución Mexicana y la Guerra Cristera. Es considerado un pueblo fantasma ya que llegó a tener más de 80 mil habitantes, incluyendo inmigrantes de diversas partes de Europa y Estados Unidos, para después de la Revolución quedarse con menos de 4 mil personas, es decir, con más de 76 mil fantasmas.

Se hará recorrido (opcional) visitando una de las Ex Haciendas más importantes y de gran actividad en la época antigua, donde conoceremos un poco de su historia y los procesos que se llevaron a cabo en ese lugar y por último descenderemos en unas minas y caminaremos por sus túneles. Regreso al centro de Mineral de Pozos. Tiempo para comida (no incluido). Después tendrán tiempo libre para recorrer el centro del pueblo, museo de historia, el jardín central, parroquia de San Pedro Apóstol, el jardín del minero.

A las 17:00 Hrs regreso a la Ciudad de México.', 'Ecoturismo', 'Básico', 879, 879, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'mineral-de-pozos-y-campo-de-lavanda', 0, 'Activo', 'Salidas 2025: Mar 29; Ago 17; Nov 9 | No incluye recorrido de minas favor de considerar gastos extras en el destino, entrada al Rancho Lavanda $50. Recorrido de Ex - Hacienda y Minas $250.00 | Fuente: Catálogo Mex-Inca 2025, página 21.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='guanajuato' AND lower(d.name)=lower('Mineral de Pozos') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='guanajuato' AND lower(d.name)=lower('Rancho de Lavanda') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda'), 'Entrada al Rancho de Lavanda', 50, 50, 0, NULL);
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='mineral-de-pozos-y-campo-de-lavanda'), 'Recorrido de minas', NULL, NULL, 0, 'Costo no especificado.');

-- Página 22: San Miguel de Allende y Atotonilco
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='guanajuato'), 'San Miguel de Allende y Atotonilco', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs. hacia San Miguel de Allende en el estado de Guanajuato.

Se visitará primero el Santuario de Jesús Nazareno en Atotonilco, se le conoce como la Capilla Sixtina de América, fue fundada en el siglo XVIII el 3 de mayo de 1740 por el Padre Alfaro y están representados todos los pasajes de la vida de Cristo en todo lo largo y ancho del templo, también fue una forma de evangelizar a los indígenas a través de las pinturas que representaban momentos de la vida cotidiana y al mismo tiempo aprendían castellano y los religiosos el náhuatl.

Continuación a San Miguel de Allende, Ciudad Patrimonio de la Humanidad declarado por la Unesco, y se tendrá tiempo para conocer El jardín principal, la parroquia de San Miguel Arcángel, el Museo Allende, el centro cultural el Nigromante y el exconvento de San Francisco.

Tiempo libre para comer, comida no incluida.

A las 17:00 hrs. regreso a la Ciudad de México.', 'Ciudad', 'Básico', 879, 879, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'san-miguel-de-allende-y-atotonilco', 0, 'Activo', 'Salidas 2025: Feb 16; May 3; Jul 19; Oct 5 | Fuente: Catálogo Mex-Inca 2025, página 22.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='guanajuato' AND lower(d.name)=lower('San Miguel de Allende') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='guanajuato' AND lower(d.name)=lower('Atotonilco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='san-miguel-de-allende-y-atotonilco'), 'Impuestos');

-- Página 23: Conventos de Hidalgo
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='hidalgo'), 'Conventos de Hidalgo', 'Cita a las 07:40 horas en Avenida de la República 140, Col. Tabacalera, Alcaldía Cuauhtémoc (a un costado del Monumento a la Revolución) para salir a las 08:00 hrs. hacia Tepeapulco en el estado de Hidalgo.

Se visitará el Templo y Ex convento de San Francisco Tepeapulco que es un conjunto religioso fundado en 1528 sobre un basamento piramidal dedicado a Huitzilopochtli, forma parte de un conjunto de edificaciones levantadas por los franciscanos en el siglo XVI y su primer guardián fue fray Andrés de Olmos, cuenta con varios anexos importantes, como el templo y la capilla de Jesús el Nazareno.

Continuación al Ex Convento de San Andrés Apóstol en Epazoyucan que comenzó a construirse por los frailes franciscanos y fue concluido alrededor de 1540 por los agustinos, cuenta con pinturas murales policromadas en el interior.

Al termino salida a la Ciudad de Pachuquilla. Se tendrá la comida. Y se visitará la parroquia de la preciosa Sangre de Cristo, construcción de 1531. Al termino se visitará el Pisal de Pachuca que es un Mural Peatonal realizado por el artista Byron Gálvez, y lleva por título “Homenaje a la Mujer del Mundo”. Al las 18:00 hrs regreso a la ciudad de México.', 'Tour en Ciudad', 'Básico', NULL, NULL, '08:00', 'Avenida de la República 140, Col. Tabacalera, Alcaldía Cuauhtémoc (a un costado del Monumento a la Revolución)', NULL, NULL, NULL, NULL, 'conventos-de-hidalgo', 0, 'Privado', 'Salidas 2025: Solo salidas especiales programadas en servicios privado | Fuente: Catálogo Mex-Inca 2025, página 23.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='conventos-de-hidalgo');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='conventos-de-hidalgo');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='conventos-de-hidalgo');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='conventos-de-hidalgo');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='conventos-de-hidalgo'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Tepeapulco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='conventos-de-hidalgo'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Epazoyucan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='conventos-de-hidalgo'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Pachuquilla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='conventos-de-hidalgo'), d.id, 4 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Pachuca') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='conventos-de-hidalgo'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='conventos-de-hidalgo'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='conventos-de-hidalgo'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='conventos-de-hidalgo'), 'Recorridos Guiados');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='conventos-de-hidalgo'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='conventos-de-hidalgo'), 'Impuestos');

-- Página 24: Dunas Rojas de Pacula
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='hidalgo'), 'Dunas Rojas de Pacula', 'Cita a las 06:40 hrs en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs hacia el poblado de Pacula localizado en el municipio de Zimapán en el estado de Hidalgo, tiempo de viaje 5hrs.

Llegada y entrada a las Dunas Rojas hermoso lugar que por la composición mineral obtienen ese color rojo intenso, la tierra cuenta con una cantidad de óxido de hierro y laterita, composición que es difícil encontrar en zonas húmedas. Tiempo para disfrutar tomando fotos y videos, caminar y descubrir hermosos paisajes, al término de nuestra estancia en el Planeta Rojo como lo conoce la gente local.

Continuación a Zimapán, Pueblo Mágico, se tendrá tiempo para comer y conocer el Centro Histórico, Casa de La Moneda, Parroquia de San Juan Bautista, entre otros atractivos.

A las 17:00 hrs abordaremos la unidad y regresaremos a la Ciudad de México.', 'Ecoturismo', 'Básico', 879, 879, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'dunas-rojas-de-pacula', 0, 'Activo', 'Salidas 2025: Mar 2; May 3; Oct 12 | No incluye admisión a las dunas, favor de considerar $50 | Fuente: Catálogo Mex-Inca 2025, página 24.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Pacula') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Dunas Rojas de Pacula') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula'), 'Coordinador de Grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='dunas-rojas-de-pacula'), 'Admisión a las Dunas Rojas de Pacula', 50, 50, 0, NULL);

-- Página 25: El Geiser
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='hidalgo'), 'El Geiser', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Tecozautla, Hidalgo para visitar el parque acuático “El Geiser” un parque inigualable, rodeado de espectáculos naturales, con un clima extraordinario todo el año y con uno de los respiraderos de volcán más impresionantes de Latinoamérica, donde las aguas termales de 75°C nos permiten desarrollar un concepto integral de beneficios para la salud, diversión, relajación y entretenimiento, lo que hará que pases con tu familia y amigos momentos incomparables.

Tiempo para disfrutar del lugar y a las 18:00 hrs. regreso a la Ciudad de México.

Llegada aproximada 20:30 hrs.

Fin de los servicios.', 'Actividades acuáticas', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'el-geiser', 0, 'Activo', 'Salidas 2025: Mar 9; Jun 8; Ago 3; Nov 23 | No incluye Admisión al Balneario, considerar $150 por persona | Fuente: Catálogo Mex-Inca 2025, página 25.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='el-geiser');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='el-geiser');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='el-geiser');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='el-geiser');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='el-geiser'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('El Geiser') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='el-geiser'), id, 1 FROM excursion_activity_types WHERE name='Actividad acuatica';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='el-geiser'), id, 2 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='el-geiser'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='el-geiser'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='el-geiser'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='el-geiser'), 'Admisión al balneario El Geiser', 150, 150, 0, NULL);

-- Página 26: Grutas de Tolantongo
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='hidalgo'), 'Grutas de Tolantongo', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs. hacia Cardonal municipio del estado de Hidalgo donde encuentra un conjunto de cuevas y cañadas llenas de vegetación y exquisitas aguas termales de color azul turquesa, llegada aproximada a las 10:30hrs, admisión a todo el conjunto que comprende grutas, túneles termales, albercas, pozas termales, senderos, puente colgante, cascadas y el maravilloso río de aguas termales color azul turquesa.

A las 17.00hrs regreso a la Ciudad de México.', 'Ecoturismo / Actividades acuáticas', 'Básico', 879, 879, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'grutas-de-tolantongo', 0, 'Activo', 'Salidas 2025: Ene 11; Abr 12; Jun 1; Oct 18 | No incluye admisión y ni traslado del estacionamiento el Molanguito a la Gruta Favor de considerar $250. | Fuente: Catálogo Mex-Inca 2025, página 26.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='grutas-de-tolantongo');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='grutas-de-tolantongo');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='grutas-de-tolantongo');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='grutas-de-tolantongo');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='grutas-de-tolantongo'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Grutas de Tolantongo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='grutas-de-tolantongo'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='grutas-de-tolantongo'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='grutas-de-tolantongo'), id, 3 FROM excursion_activity_types WHERE name='Actividad acuatica';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='grutas-de-tolantongo'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='grutas-de-tolantongo'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='grutas-de-tolantongo'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='grutas-de-tolantongo'), 'Admisión y traslado local en Tolantongo', 250, 250, 0, 'Incluye el traslado desde El Molanguito según el catálogo.');

-- Página 27: Real del Monte y Prismas Basálticos
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='hidalgo'), 'Real del Monte y Prismas Basálticos', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia El pueblo mágico de Real del Monte ubicado en el estado de Hidalgo en la zona turística conocida como el Corredor de la montaña.

Al llegar, se visitará el monumento al minero, la iglesia de nuestra señora del Rosario y sus callejones. Se tendrá tiempo libre, se sugiere probar los famosos Pastes del Portal, tradición de los primeros mineros ingleses que llegaron a este lugar.

Continuación a los impresionantes Prismas Basálticos, formaciones rocosas en forma octagonal con diversas caídas de agua, tiempo libre para comer.

A las 18:00 hrs. regreso a la Ciudad de México.', 'Ecoturismo', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'real-del-monte-y-prismas-basalticos', 0, 'Activo', 'Salidas 2025: Ene 26; Abr 5; Jun 15; Oct 11 | No incluye admisión a los Primas Basálticos, tiene un costo de $100.00 pesos | Fuente: Catálogo Mex-Inca 2025, página 27.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Real del Monte') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Prismas Basálticos') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos'), 'Recorrido Guiado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='real-del-monte-y-prismas-basalticos'), 'Admisión a Prismas Basálticos', 100, 100, 0, NULL);

-- Página 28: Secretos de San Agustín Metzquititlán
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='hidalgo'), 'Secretos de San Agustín Metzquititlán', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs. hacia la San Agustín Metzquititlán en el estado de Hidalgo.

Se visitará la Cueva de la Malinche atravesando un sendero contemplando los paisajes enclavados en la Reserva de la Biosfera Barranca de Metztitlán, en este destino se podrán apreciar las formaciones rocosas y pinturas rupestres encontradas, durante el recorrido se podrá apreciar las distintas cactáceas de la región.

Salida en ruta el centro de San Agustín Metzquititlán, en ruta se visitará la Iglesia de Santa María Xoxoteco, para conocer sus pinturas que causaron polémica en su tiempo por plasmar imágenes representado a los pecados.

Continuación al Arroyo Escondido, llegaremos a la localidad de Milpillas donde abordaremos una camioneta local para recorrer 3 km de terracería para llegar a un rio extinto donde se podrá observar las formaciones rocosas que se formaron debido a la erosión del agua y el viento durante miles de años, dando como resultado unas formaciones espectaculares. Al termino traslado a San Agustín Mezquititlán

Visitaremos una Botica antigua que actualmente es restaurante y se tendrá tiempo para comer.

Por último, se dará degustación de Licores de la Región.

A las 17:00 hrs se realizará el traslado a la Ciudad de México.', 'Ecoturismo', 'Básico', NULL, NULL, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'secretos-de-san-agustin-metzquititlan', 0, 'Privado', 'Salidas 2025: Programadas en salidas especiales en servicios en privado | No incluye admisiones de ningún tipo (favor de considerar gastos extras en el destino, recorrido y admisión Cueva de la Malinche, traslado y admisión arroyo escondido y cueva de los murciélagos 220 pesos) se proporciona | Fuente: Catálogo Mex-Inca 2025, página 28.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('San Agustín Metzquititlán') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Cueva de la Malinche') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Arroyo Escondido') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan'), 'Coordinador de Grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-san-agustin-metzquititlan'), 'Recorridos y admisiones locales', 220, 220, 0, 'Cueva de la Malinche, Arroyo Escondido y Cueva de los Murciélagos.');

-- Página 29: Tula y Museo del Virreinato
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='hidalgo'), 'Tula y Museo del Virreinato', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Zona Arqueológica de Tula.

El esplendor de la antigua ciudad quedó representado por los vestigios que hoy en día componen la zona arqueológica, como la pirámide B o Edificio de los Atlantes, el Palacio Quemado, el Altar Central, el Coatepantli o Muro de las Serpientes, los Juegos de Pelotas y el Tzompantli.

La belleza de esta zona se aprecia conociendo el jardín botánico que se atraviesa para llegar a los basamentos.

Continuación al Pueblo Mágico de Tepotzotlán, aquí se encuentra el antiguo Colegio de San Francisco Javier, fue el lugar donde se instauraron tres colegios para los niños indígenas y para los jesuitas.

Se explicará la fachada del Templo de San Francisco Javier. Se tendrá tiempo libre para la comida.

A las 17:00 hrs Regreso a la Ciudad de México

Fin de los servicios.', 'Ecoturismo', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'tula-y-museo-del-virreinato', 0, 'Privado', 'Salidas 2025: Programadas en salidas especiales en servicios en privado | No incluye: Admisión a zona arqueológica de Tula $90 Admisión al museo del Virreinato $90 | Fuente: Catálogo Mex-Inca 2025, página 29.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='hidalgo' AND lower(d.name)=lower('Zona Arqueológica de Tula') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Tepotzotlán') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Museo Nacional del Virreinato') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato'), 'Transportación desde la Ciudad de México');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato'), 'Recorrido Guiado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato'), 'Admisión a la Zona Arqueológica de Tula', 90, 90, 0, NULL);
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='tula-y-museo-del-virreinato'), 'Admisión al Museo Nacional del Virreinato', 90, 90, 0, NULL);

-- Página 30: Tlalpujahua - Tour de un día
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='michoacan'), 'Tlalpujahua - Tour de un día', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Tlalpujahua.

Llegada aproximada 10:30 hrs. y visita a la mina 2 estrellas (admisión no incluida) así como a su museo de minería. A principios del siglo XX se abrió la mina dos estrellas sinónimo de tecnología, y que llegó a ser la principal mina de oro y plata del país. Sus años más productivos fueron de 1905 a 1913. En ese tiempo trabajaron en ese sitio cinco mil empleados y la producción alcanzó los 45 mil kilos de oro y 40 mil de plata. Con la Revolución decayó la producción minera. Cerraron casi todas las minas del país, pero “La Dos Estrellas” siguió trabajando, aunque a nuestro país le quedó muy poco beneficio de la actividad de esa mina ya que la mayor parte del oro salió hacia Inglaterra.

Comida (no incluida).

Visita al Santuario de Nuestra Señora del Carmen, casa de Santa Claus con sus exclusivos diseños de artesanía navideña, casa de conservas donde podrás adquirir productos elaborados de forma artesanal a base de guayaba, tejocote e higo con una serie de licores deliciosos como excelentes digestivos.

Enseguida hacemos parada a la casa de los Hermanos Rayón personajes importantes para la lucha del movimiento independiente donde se encuentran maquetas, fotos y artículos personales que datan de aquella época.

18:00 hrs. regreso a la Ciudad de México.

Llegada aproximada a las 21:00 hrs.', 'Tour en Ciudad', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'tlalpujahua-tour-de-un-dia', 0, 'Activo', 'Salidas 2025: Abr 6; Jun 15; Sept 7; Nov 22 | No incluye Admisión a la Mina 2 estrellas, considerar $30 pesos | Fuente: Catálogo Mex-Inca 2025, página 30.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='michoacan' AND lower(d.name)=lower('Tlalpujahua') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='michoacan' AND lower(d.name)=lower('Mina Dos Estrellas') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia'), 'Recorridos Guiados');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='tlalpujahua-tour-de-un-dia'), 'Admisión a Mina Dos Estrellas', 30, 30, 0, NULL);

-- Página 31: Los Azufres Spa y Laguna Larga
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='michoacan'), 'Los Azufres Spa y Laguna Larga', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs, con destino a Los Azufres, en el Estado de Michoacán.

El Parque nacional Los Azufres que se ubica entre montañas con pinos y abetos, lo que da una vista espectacular. En el lugar se registra actividad volcánica que genera propiedades termales y minerales al agua del lugar, que son valoradas por sus propiedades curativas.

Visitaremos el Spa Los Azufres y se dará tiempo libre para que realicen el tradicional baño de barro, que se acompaña con un baño de vapor y baño de aguas termales.

Se tendrá la opción de quedarse en el Spa o visitar el Campamento Turístico Laguna Larga (admisión no incluida) que es un parque turístico que se encuentra a la orilla de una laguna de color esmeralda y rodeado de un bosque espectacular.

A las 16:40 hrs. regreso a la Ciudad de México.', 'Actividades acuáticas / Ecoturismo', 'Básico', 879, 879, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'los-azufres-spa-y-laguna-larga', 0, 'Activo', 'Salidas 2025: Ene 25; Mar 8; May 31; Ago 2; Oct 4 | No Incluye Admisión al Spa y al centro Ecoturístico laguna larga Admisión Spa 90 pesos Admisión Laguna Larga 90 pesos | Fuente: Catálogo Mex-Inca 2025, página 31.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='michoacan' AND lower(d.name)=lower('Los Azufres Spa') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='michoacan' AND lower(d.name)=lower('Laguna Larga') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga'), id, 3 FROM excursion_activity_types WHERE name='Actividad acuatica';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga'), 'Transportación redonda desde la CDMX');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga'), 'Admisión a Los Azufres Spa', 90, 90, 0, NULL);
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='los-azufres-spa-y-laguna-larga'), 'Admisión a Laguna Larga', 90, 90, 0, NULL);

-- Página 32: Mariposas y Angangueo
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='michoacan'), 'Mariposas y Angangueo', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia la reserva de la biosfera de la Mariposa Monarca, El santuario Sierra Chincua en el Estado de Michoacán.

Llegada al santuario Sierra Chincua, escondido entra montañas cubiertas de pinares. Rincón de la Naturaleza que mantiene uno de esos misterios de la vida y que desde tiempos inmemoriales cada año llegan hasta estos bosques de pinos, abetos y oyamel, millones de mariposas monarca venidas desde los confines del norte de los Estados Unidos y Canadá tras haber recorrido miles de Kilómetros.

Se realizará un recorrido cruzando los senderos y parajes para llegar a la zona de avistamiento.

Al término del recorrido se les dará tiempo libre para comer (comida no incluida) y disfrutar del lugar.

Continuación hacia el Pueblo Mágico de Angangueo, se tendrá tiempo para pasear por las calles de este hermoso pueblo Mágico.

A las 17:30 hrs. salida regreso a la Ciudad de México. Llegada aproximada a las 21:00 hrs.', 'Ecoturismo', 'Medio-Alto', 789, 789, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'mariposas-y-angangueo', 0, 'Activo', 'Salidas 2025: Ene 19, 25; Feb 16, 22; Dic 21 | No Incluye Admisión al Santuario de Mariposa Monarca, considerar $100 por adulto y $90 menor | Fuente: Catálogo Mex-Inca 2025, página 32.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposas-y-angangueo');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposas-y-angangueo');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposas-y-angangueo');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposas-y-angangueo');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mariposas-y-angangueo'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='michoacan' AND lower(d.name)=lower('Santuario de la Mariposa Monarca') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mariposas-y-angangueo'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='michoacan' AND lower(d.name)=lower('Angangueo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mariposas-y-angangueo'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mariposas-y-angangueo'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mariposas-y-angangueo'), id, 3 FROM excursion_activity_types WHERE name='Observacion de fauna';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mariposas-y-angangueo'), 'Transportación desde la CDMX');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mariposas-y-angangueo'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mariposas-y-angangueo'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='mariposas-y-angangueo'), 'Admisión al Santuario de la Mariposa Monarca', 100, 90, 0, NULL);

-- Página 33: Mariposa Monarca y Tlalpujahua
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='michoacan'), 'Mariposa Monarca y Tlalpujahua', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia la reserva de la biosfera de la mariposa monarca.

Llegada al santuario Sierra Chincua, escondido entra montañas cubiertas de pinares. Rincón de la Naturaleza que mantiene uno de esos misterios de la vida y que desde tiempos inmemoriales cada año llegan hasta estos bosques de pinos, abetos y oyamel, millones de mariposas monarca venidas desde los confines del norte de los Estados Unidos y Canadá tras haber recorrido miles de Kilómetros.

Continuamos hacia el Pueblo Mágico Tlalpujahua, donde usted podrá visitar los lugares más representativos de este sitio, famoso por su espectacular santuario y la bella artesanía que ahí se produce, la esfera navideña.

Tiempo libre para comer (comida no incluida) y disfrutar del lugar.

A las 18:00 hrs. salida regreso a la Ciudad de México. Llegada aproximada a las 21:00 hrs.', 'Ecoturismo', 'Medio-Alto', 789, 789, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'mariposa-monarca-y-tlalpujahua', 0, 'Activo', 'Salidas 2025: Ene 5, 11; Feb 2, 8; Mar 2; Dic 14 | No Incluye Admisión al Santuario de Mariposa Monarca, considerar $100 por adulto y $90 menor | Fuente: Catálogo Mex-Inca 2025, página 33.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='michoacan' AND lower(d.name)=lower('Santuario de la Mariposa Monarca') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='michoacan' AND lower(d.name)=lower('Tlalpujahua') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua'), id, 3 FROM excursion_activity_types WHERE name='Observacion de fauna';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='mariposa-monarca-y-tlalpujahua'), 'Admisión al Santuario de la Mariposa Monarca', 100, 90, 0, NULL);

-- Página 34: Manantiales y Yecapixtla
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='morelos'), 'Manantiales y Yecapixtla', 'Cita a las 07:00 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:30 hrs, hacia el Estado de Morelos al balneario Los Manantiales (admisión no incluida).

Al llegar podrá disfrutar de la naturaleza en un marco de árboles, sol, aire puro y agua abundante circulando permanentemente, en donde niños, jóvenes y adultos podrán vivir una experiencia única. Dentro del balneario podrán encontrar cascadas naturales, pozas de agua hipotermal directo de los manantiales, albercas, chapoteaderos, restaurante, tienda de abarrotes, vestidores, regaderas y sanitarios.

14:00 hrs salida del balneario a Yecapixtla, famoso por la gran calidad de su cecina de res, aquí podrán degustar la deliciosa, realizar compras o visitar el Ex Convento de San Juan Bautista, construido por la orden de los agustinos.

17:30 hrs Regreso a la Ciudad de México.', 'Actividades acuáticas', 'Básico', NULL, NULL, '07:30', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'manantiales-y-yecapixtla', 0, 'Privado', 'Salidas 2025: Programadas en salidas especiales en servicios en privado | No incluye admisión considerar: Adulto $130.00 Niño (de 3 a 11 años) $110.00 | Fuente: Catálogo Mex-Inca 2025, página 34.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Balneario Los Manantiales') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Yecapixtla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla'), id, 1 FROM excursion_activity_types WHERE name='Actividad acuatica';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla'), id, 2 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla'), 'Transportación desde la Ciudad de México');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla'), 'Coordinador de Grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='manantiales-y-yecapixtla'), 'Admisión al Balneario Los Manantiales', 130, 110, 0, 'Tarifa infantil de 3 a 11 años.');

-- Página 35: Ruta gastronómica: Arroz, Sake y Cecina
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='morelos'), 'Ruta gastronómica: Arroz, Sake y Cecina', 'Cita a las 07:00 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:20 hrs. hacia la ciudad de Cuautla en el estado de Morelos, llegada aproximada a las 10:15 hrs. a la Hacienda arrocera Buenavista, la más importante y famosa del estado de Morelos, fundada en 1732, considerada Monumento Histórico ya que tuvo participación importante en la revolución.

Esta hacienda fue almacén, fábrica de cañones, balas, armas, metrallas, hospital y actualmente molino, envasadora y distribuidora del mejor arroz del mundo, donde más de 500 productores entregan sus cosechas.

Conoceremos el proceso de blanqueo, secado, seleccionado, clasificado, empacado y distribuido. En el año de 1836 el arroz de Morelos obtiene en la exposición internacional de Paris la medalla de plata como el mejor arroz del mundo, en 1936 en Hamburgo Alemania le otorgan un certificado como el mejor arroz de su clase, en 1993 en Madrid obtiene el distintivo de calidad internacional y en 1994 gana el gran premio de América Latina por su calidad.

Al término de la visita continuaremos hacia una parcela donde un productor mostrara el proceso de cultivo con el método tradicional a través del cual se consigue un arroz con denominación de origen.

Continuación para conocer un proceso artesanal de elaboración de sake, bebida japonesa a base de arroz.

A continuación, nos trasladamos a Yecapixtla para comer una deliciosa cecina, tiempo libre para caminar por el mercado y hacer algunas compras.

A las 18:00 hrs regreso a la Ciudad de México.', 'Agroturismo', 'Básico', NULL, NULL, '07:20', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'ruta-gastronomica-arroz-sake-y-cecina', 0, 'Privado', 'Salidas 2025: Salidas programadas en servicio privado | Fuente: Catálogo Mex-Inca 2025, página 35.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Hacienda Arrocera Buenavista') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Cuautla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Yecapixtla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), id, 1 FROM excursion_activity_types WHERE name='Agroturismo';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), id, 2 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), 'Recorrido guiado por el Molino de Arroz Buenavista');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), 'Visita a parcela de cultivo y explicación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), 'Comida a base de Cecina');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), 'Explicación de elaboración de Cecina');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-gastronomica-arroz-sake-y-cecina'), 'Impuestos');

-- Página 36: Las Estacas
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='morelos'), 'Las Estacas', 'Cita a las 06:30 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 06:45 hrs, hacia el Estado de Morelos al balneario las estacas.

Al llegar podrá disfrutar de la naturaleza enmarcada por un rio de agua cristalina.

Se destinará tiempo libre para disfrutar del rio y las albercas. Dentro del balneario podrán realizar actividades como Snorkel, buceo, paseo en balsa, kayak, paddle y tirolesa.

A las 17:00 hrs regreso a la Ciudad de México.', 'Actividades acuáticas', 'Básico', NULL, NULL, '06:45', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'las-estacas', 0, 'Privado', 'Salidas 2025: Salidas especiales programadas en servicio en privado | Nota: No incluye admisión al balneario, esta tiene un costo de $460. | Fuente: Catálogo Mex-Inca 2025, página 36.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='las-estacas');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='las-estacas');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='las-estacas');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='las-estacas');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='las-estacas'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Las Estacas') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='las-estacas'), id, 1 FROM excursion_activity_types WHERE name='Actividad acuatica';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='las-estacas'), id, 2 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='las-estacas'), 'Transportación desde la Ciudad de México');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='las-estacas'), 'Coordinador de Grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='las-estacas'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='las-estacas'), 'Admisión a Las Estacas', 460, 460, 0, NULL);

-- Página 37: Jardines de México y Hacienda Vista Hermosa
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='morelos'), 'Jardines de México y Hacienda Vista Hermosa', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Jardines de México en Jojutla, Morelos.

Se visitará este jardín contemplativo que tiene 51 hectáreas, considerado el más grande del mundo y se encuentra dividido en 7 jardines.

Se dará tiempo para conocer los jardines cada uno de estos jardines como lo son el “Jardín Italiano”, que te remontará a la época del renacimiento; el “Jardín Japonés”, lleno de tranquilidad, paz y significados milenarios; el “Jardín del desierto”, que alberga especies de cactáceas rescatadas de las zonas desérticas y semidesérticas de nuestro país; el “Jardín Tropical”, que refleja la diversidad de en un clima adaptado para su crecimiento; el “Abanico de Flores” con figuras y colores que maravillarán tu vista; el “Jardín 4 primaveras”, cuya particularidad es que sus flores rotan según las cuatro estaciones.

A las 14:00 hrs salida en dirección a la Hacienda San José Vista Hermosa, aquí será la comida, (comida a la carta, no incluida) fue fundada en 1529 por Hernán Cortés, La Hacienda a fue centro de la vida, cultura y actividad de la comarca. Careciendo de hierro y madera, fue construida de piedra con las proporciones de una fortaleza, rodeada de colosales muros, incluyendo en sus dominios el edificio residencial, caballerizas, establos y las magníficas instalaciones de piedra usadas en la refinería de azúcar.

A las 17:00 hrs. regreso a la ciudad de México.', 'Tour de Ciudad', 'Básico', 1169, 1099, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'jardines-de-mexico-y-hacienda-vista-hermosa', 0, 'Activo', 'Salidas 2025: Mar 22; Jun 14; Sept 6 | Menor de 3 a 12 años. Tarifa de adulto mayor: $1,099 con copia y presentación de credencial INAPAM/INSEN. | Fuente: Catálogo Mex-Inca 2025, página 37.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Jardines de México') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Hacienda Vista Hermosa') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa'), 'Admisión a Jardines de México');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa'), 'Recorrido Guiado en Jardines de México');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-de-mexico-y-hacienda-vista-hermosa'), 'Impuestos');

-- Página 38: Jardines de México con Tepoztlán
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='morelos'), 'Jardines de México con Tepoztlán', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Jardines de México en Jojutla, Morelos. JARDINES DE MÉXICO: Con 51 hectáreas, el jardín contemplativo más grande del mundo y está dividido en 8 jardines Conoce el “Jardín Italiano”, que te remontará a la época del renacimiento, el “Jardín Japonés”, lleno de tranquilidad, paz y significados milenarios, el “Jardín de Cactáceas”, que alberga especies rescatadas de las zonas desérticas y semidesérticas de nuestro país, el “Jardín Tropical”, que refleja la diversidad vegetal que tenemos a nuestro alrededor, un “Abanico de Flores” con figuras y colores que maravillarán tu vista, el “Jardín 4 primaveras”, cuya particularidad es que sus flores rotan según las cuatro estaciones.

A las 13:30 hrs salida al pueblo mágico de Tepoztlán localizado en el extremo de un pequeño valle rodeado por altas montañas y grandes peñas de formas caprichosas que configuran un paisaje muy especial. Entre las peñas se encuentra el famoso Tepozteco, una roca que se eleva a casi 400 metros sobre el nivel del pueblo, en cuya cima se ubica una pequeña pirámide que es visitada cada semana por varios miles de personas y desde la cual se tiene una magnífica vista del pueblo y del resto del valle. Comida y tiempo libre para disfrutar de este maravilloso lugar, opcionalmente, se puede subir al cerro del Tepozteco. 18:00 pm. Regreso a la ciudad de México.', 'Tour de Ciudad', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, 18, NULL, NULL, 'jardines-de-mexico-con-tepoztlan', 0, 'Privado', 'Salidas 2025: Servicios especiales programados en privado Mínimo de 18 pasajeros | No incluye Alimentos ni bebidas Propinas Gasto de índole personal No incluye admisión, favor de considerar $270 por persona | Fuente: Catálogo Mex-Inca 2025, página 38.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Jardines de México') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Tepoztlán') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='jardines-de-mexico-con-tepoztlan'), 'Admisión a Jardines de México', 270, 270, 0, NULL);

-- Página 39: Tlayacapan y Tepoztlán
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='morelos'), 'Tlayacapan y Tepoztlán', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia al municipio de Tlayacapan, Morelos.

Visita al pueblo mágico de Tlayacapan ubicado a 7 km. De Oaxtepec, aquí visitaremos el Ex Convento de San Juan Bautista de la orden de los agustinos en su museo se exponen las momias descubiertas en el año de 1982 en el interior de la nave mayor y las que nos muestran los diferentes personajes que fueron sepultados en dicho lugar, cabe destacar que este poblado se distingue por sus trabajos artesanales como la alfarería de barro vidriado, pintado o bruñido, además de la elaboración de cazuelas de cualquier tamaño. También fabrican gran variedad de ollas (las famosas ollas de cuatro orejas), jarros, cántaros y comales. Tendremos tiempo libre para la compra de este tipo de artesanías.

Salida al pueblo mágico de Tepoztlán localizado en el extremo de un pequeño valle rodeado por altas montañas y grandes peñas de formas caprichosas que configuran un paisaje muy especial. Entre las peñas se encuentra el famoso Tepozteco, una roca que se eleva a casi 400 metros sobre el nivel del pueblo, en cuya cima se ubica una pequeña pirámide que es visitada cada semana por varios miles de personas y desde la cual se tiene una magnífica vista del pueblo y del resto del valle.

Comida y tiempo libre para disfrutar de este maravilloso lugar, se visitará el mercado artesanal, el mercado gastronómico y la fachada principal del convento.

18:00 pm. Regreso a la ciudad de México.', 'Tour de Ciudad', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'tlayacapan-y-tepoztlan', 0, 'Activo', 'Salidas 2025: Abr 13; Sept 27 | Fuente: Catálogo Mex-Inca 2025, página 39.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Tlayacapan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Tepoztlán') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan'), 'Recorridos guiados');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlayacapan-y-tepoztlan'), 'Impuestos.');

-- Página 40: Jardines Iluminados
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='morelos'), 'Jardines Iluminados', 'Cita a las 10:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 11:00 hrs. hacía el Pueblo Mágico Tepoztlán en el Estado de Morelos.

Llegada y tiempo libre para comer, también se puede visitar el Exconvento de Tepoztlán, el Museo de Arte Prehispánico y caminar por sus calles empedradas admirando el arte callejero.

A las 15:30 hrs traslado a Jardines de México, los jardines florales más grandes del mundo, para llegar a las 17:00 hrs.

Al caer la noche, prepárate para el gran Encendido Navideño, un emocionante conteo regresivo que transformará los jardines en un paisaje iluminado, lleno de color y espíritu navideño. Posteriormente por su cuenta podrá realizar recorrido por los jardines con espectáculos navideños y con fuegos artificiales.

21:30 hrs. Regreso a la Ciudad de México.

23:00 hrs. Llegada aproximada.', 'Tour de Ciudad', 'Básico', 1299, 1299, '11:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'jardines-iluminados', 0, 'Activo', 'Salidas 2025: Dic 13, 27 | El encabezado omite la hora; el itinerario indica salida a las 11:00. | Fuente: Catálogo Mex-Inca 2025, página 40.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-iluminados');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-iluminados');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-iluminados');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='jardines-iluminados');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-iluminados'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Tepoztlán') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-iluminados'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='morelos' AND lower(d.name)=lower('Jardines de México') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-iluminados'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='jardines-iluminados'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-iluminados'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-iluminados'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='jardines-iluminados'), 'Admisión a Jardines de México en Recorrido Nocturno');

-- Página 41: Aguas Termales de Chignahuapan
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Aguas Termales de Chignahuapan', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia el municipio de Chignahuapan, Puebla, para visitar el balneario Aguas Termales de Chignahuapan.

Dentro del balneario podrán disfrutar de la agradable temperatura de las aguas termales, así como de un paisaje único.

Las instalaciones acuáticas del balneario son las siguientes: Albercas techadas, albercas al aire libre, albercas familiares y albercas privadas.

Tiempo para disfrutar del lugar y a las 18:00 hrs. regreso a la Ciudad de México.

Llegada aproximada 20:30 hrs. Fin de los servicios.', 'Actividades acuáticas', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'aguas-termales-de-chignahuapan', 0, 'Privado', 'Salidas 2025: Solo salidas programadas en servicios privado | Fuente: Catálogo Mex-Inca 2025, página 41.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Chignahuapan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Aguas Termales de Chignahuapan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan'), id, 1 FROM excursion_activity_types WHERE name='Actividad acuatica';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan'), id, 2 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan'), 'Admisión al balneario');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan'), 'Comida tres tiempos');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='aguas-termales-de-chignahuapan'), 'Impuestos');

-- Página 42: Africam Safari y Val'Quirico
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Africam Safari y Val''Quirico', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs hacia Africam Safari en Puebla.

Llegada al parque a las 10:00 hrs e iniciamos recorrido por la zona de animales completamente en libertad como: Jirafas, antílopes, monos, rinocerontes, leones, tigres, capibaras etc.

Continuación para realizar el recorrido peatonal en zoológico menor, donde ya los animales están en cautiverio, mariposario, aviario, cocodrilos, cueva de murciélagos, Famingos rosados, etc.

Continuación a Val Quirico construido en los vestigios de la hacienda Santa Águeda, en el estado de Tlaxcala. Tiene el aspecto de un pueblo de arquitectura medieval con influencias de las regiones de la Toscana y Umbría (Italia) y de Segovia (España). Aquí se tendrá la tarde libre para comida y actividades en Val Quirico.

Regreso a la CDMX a las 18:00 hrs.', 'Tour de Ecoturismo', 'Básico', 949, 949, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'africam-safari-y-valquirico', 0, 'Activo', 'Salidas 2025: Mar 8; Jun 21; Oct 12 | Nota: No incluye la admisión a Africam safari: Adulto: $ 385 Niño: $ 375 Adulto INAPAM: $ 192 | Fuente: Catálogo Mex-Inca 2025, página 42.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Africam Safari') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Val''Quirico') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico'), id, 3 FROM excursion_activity_types WHERE name='Observacion de fauna';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='africam-safari-y-valquirico'), 'Admisión a Africam Safari', 385, 375, 0, 'Tarifa INAPAM informativa: $192.');

-- Página 43: Atlixco de las Flores y Chipilo - Jardín Mágico
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Atlixco de las Flores y Chipilo - Jardín Mágico', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs hacia Atlixco de las Flores reconocido como un importante productor agrícola y floricultor a nivel nacional e internacional.

Se visitará el Jardín Mágico, aquí se tendrá tiempo para realizar compras en la sección que corresponde al Vivero o también visitar el Jardín botánico (es opcional y la admisión no está incluida) donde se exhiben varias esculturas adornadas con flores y distintas variedades de plantas y flores.

Traslado al Centro histórico de Atlixco se realizará un recorrido guiado donde se visitará el Palacio Municipal, la Parroquia de Atlixco dedicada a la Natividad de nuestra señora, el Templo de la Tercera Orden y el Exconvento Franciscano. Tarde libre para comer (no incluido).

A las 16:30 hrs salida en dirección a Chipilo un sitio que se formó con base a la promesa de riqueza que hizo el presidente Porfirio Díaz a los pobladores de una pequeña villa del norte de Italia, en este lugar se recomienda comprar productos lácteos elaborados en la región.

A las 18:00 hrs abordaremos la unidad y regresaremos a la Ciudad de México.', 'Tour en Ciudad', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'atlixco-de-las-flores-y-chipilo-jardin-magico', 0, 'Activo', 'Salidas 2025: Abr 6; Jun 8; Ago 10 | Nota: La admisión al jardín Mágico tiene un costo de $55 pesos | Fuente: Catálogo Mex-Inca 2025, página 43.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Atlixco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Chipilo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Jardín Mágico') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico'), 'Guía en Atlixco');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-jardin-magico'), 'Admisión al Jardín Mágico', 55, 55, 0, NULL);

-- Página 44: Atlixco de las Flores y Chipilo - Tranvía y quesos
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Atlixco de las Flores y Chipilo - Tranvía y quesos', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs hacia Atlixco de las Flores reconocido como un importante productor agrícola y floricultor a nivel nacional e internacional.

Chipilo un sitio que se formó con base a la promesa de riqueza que hizo el presidente Porfirio Díaz a los pobladores de una pequeña villa del norte de Italia, en este lugar se tendrá una plática sobre la fundación de Chipilo, su historia las tradiciones que mantiene. Tendremos una degustación compartida de quesos.

Se recomienda comprar productos lácteos elaborados en la región.

Traslado al Centro histórico de Atlixco se abordaremos el tranvía el para conocer el Jardín Mágico, Calles principales, Mirador de Cristal, mural de las escalinatas.

Tarde libre para comer (no incluido).

A las 18:00 hrs abordaremos la unidad y regresaremos a la Ciudad de México.', 'Tour en Ciudad', 'Básico', 699, 699, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'atlixco-de-las-flores-y-chipilo-tranvia-y-quesos', 0, 'Activo', 'Salidas 2025: Abr 6 | Nota: La admisión al jardín Mágico tiene un costo de $55 pesos | Fuente: Catálogo Mex-Inca 2025, página 44.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Atlixco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Chipilo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Jardín Mágico') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), id, 3 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), 'Recorrido en tranvía en Atlixco');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), 'Degustación de Quesos');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='atlixco-de-las-flores-y-chipilo-tranvia-y-quesos'), 'Admisión al Jardín Mágico', 55, 55, 0, NULL);

-- Página 45: Cascadas Paraíso en Honey
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Cascadas Paraíso en Honey', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs, hacia la sierra Norte del Estado de Puebla, cerca del poblado Honey.

Visita a las Cascadas Paraíso, un lugar rodeado de naturaleza donde haremos un recorrido a través de diversas cascadas que te dejarán maravillado, aquí podrás comprobar el por qué se le conoce con ese nombre.

Las cascadas que se encuentran en este lugar son: Cascada Arcoíris, Cascada el Salto, Cascada Cañón del sumidero de Honey, Cascada El Beso, Cascada Senda de Luz, Cascada de los Duendes, Cascada Agua Clara, Cascada Fuente de Vida, Cascada Vuelo de Ángel, Cascadas Paraíso.

Al término del recorrido se tendrá tiempo libre, se puede visitar el puente colgante y tiempo para comer (no incluido)

17:00 hrs.

Regreso a la Ciudad de México', 'Ecoturismo', 'Media-Alta', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'cascadas-paraiso-en-honey', 0, 'Activo', 'Salidas 2025: Feb 23; May 4; Ago 24; Oct 19; Dic 20 | No Incluye Admisión a las Cascadas. Este tiene un costo de 100 pesos | Fuente: Catálogo Mex-Inca 2025, página 45.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Honey') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Cascadas Paraíso') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey'), 'Transportación redonda desde la Ciudad de México');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey'), 'Guía');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='cascadas-paraiso-en-honey'), 'Admisión a Cascadas Paraíso', 100, 100, 0, NULL);

-- Página 46: Cascadas Tulimán y Salto de Quetzalapan
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Cascadas Tulimán y Salto de Quetzalapan', 'Cita 07:00 hrs en Florencia No.70 esquina con Liverpool, para salir 07:30 hrs con destino a la Cascada Tulimán en el Estado de Puebla.

Llegada aproximada a las 10:30 horas. Se proseguirá el camino hacia la Cascada El Salto de Quetzalapan (no incluye admisión) para llegar al punto de la caída de las cascadas es necesario descender 365 escalones de piedra, los habitantes de la zona comentan que se colocó uno por cada día del año. Al descender un poco más se podrá admirar desde el mirador, la cascada con más de 100 metros.

continuación a el Parque Ecoturístico Tulimán (no incluye admisión) en donde podrá disfrutar de una incomparable vista de una cascada de aproximadamente 300 metros de altura, el parque cuenta con circuitos para disfrutar del senderismo. Se dará tiempo libre para desayunar (no incluido). La Zona 1 conduce a las cascadas, la Zona 2 a la poza de agua mineral (se desciende 800 metros serpenteando el río) y la Zona 3 al punto donde se unen los dos ríos. El camino se disfruta con la belleza de los árboles decorados con heno.

Se dará tiempo para comer (no incluido) y realizar actividades como deslizarse por una tirolesa de más de 120 metros de altura, escalar a rappel o cruzar el puente colgante.

Regreso a la Ciudad de México: 17:30 horas.

Fin de los servicios.', 'Ecoturismo', 'Media-Alta', NULL, NULL, '07:30', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'cascadas-tuliman-y-salto-de-quetzalapan', 0, 'Privado', 'Salidas 2025: Solo salidas programadas en servicios privado | No incluye Admisiones favor de considerar 50 pesos en Cascada salto de Quetzalapan y 150 pesos en cascadas Tuliman. | La página muestra dos niveles de dificultad (Media-Alta y Básico); se conservó Media-Alta por la descripción de 365 escalones y senderos. | Fuente: Catálogo Mex-Inca 2025, página 46.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Cascadas Tulimán') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Salto de Quetzalapan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan'), 'Admisión al Salto de Quetzalapan', 50, 50, 0, NULL);
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='cascadas-tuliman-y-salto-de-quetzalapan'), 'Admisión a Cascadas Tulimán', 150, 150, 0, NULL);

-- Página 47: Chignahuapan y Salto de Quetzalapan
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Chignahuapan y Salto de Quetzalapan', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Chignahuapan.

Llegada aproximada a las 11:00 hrs. y visita a una fábrica de esferas navideñas donde tendremos oportunidad de conocer el proceso de elaboración y decorado. Enseguida, recorrido peatonal para conocer la Basílica de la Inmaculada Concepción, en cuyo interior se encuentra la escultura de la virgen más grande bajo techo en América Latina, con una altura de más de 12 metros, El Kiosco de maderas finas de estilo mudéjar.

Tiempo libre para comer (comida no Incluida)

Posteriormente, traslado al salto de Quetzalapan (admisión no incluida) la cual es una espectacular cascada con una caída de cerca de 200 metros de altura enclavada en la barranca. Podremos admirar también la antigua planta hidroeléctrica donde se generaba energía que daba vida a Chignahuapan y por donde se llega bajando 300 escalones.

A las 18:00 hrs. regreso a la Ciudad de México.', 'Tour en Ciudad / Ecoturismo', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'chignahuapan-y-salto-de-quetzalapan', 0, 'Activo', 'Salidas 2025: Mar 9; May 17; Sept 7; Nov 22 | No incluye admisión a la cascada Salto de Quetzalapan, tiene un costo de $50 | Fuente: Catálogo Mex-Inca 2025, página 47.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Chignahuapan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Salto de Quetzalapan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan'), id, 3 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan'), 'Guía certificado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='chignahuapan-y-salto-de-quetzalapan'), 'Admisión al Salto de Quetzalapan', 50, 50, 0, NULL);

-- Página 48: Ruta del Chile en Nogada: Chilares y cocineras tradicionales
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Ruta del Chile en Nogada: Chilares y cocineras tradicionales', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs hacia los chilares de San Martín Texmelucan, la población cuenta con más de 300 productores que se dedican a la siembra de chile poblano criollo, en la cual se siembran al menos de 500 toneladas. Tendrá la oportunidad de cosechar sus chiles (Costo adicional), recorrer la zona de cultivo y conocer la historia de este vegetal.

Continuación al centro de San Martín Texmelucan, donde podrá conocer el Ex Convento de Santa María Magdalena para admirar la belleza que se resguarda en su interior y la Parroquia de San Martín obispo donde se realizan las fiestas patronales de la localidad con manifestaciones culturales como la elaboración de alfombras y costosos arreglos florales en la portada principal.

A las 14:30 hrs se llevará a cabo una comida de Chiles en Nogada con cocineras tradicionales de la zona (Comida no incluida), este es un platillo representativo de la cocina mexicana que hace referencia a los colores de la bandera por los ingredientes con los que se presenta: el verde del chile y el perejil, el blanco de la nogada y el rojo de la granada.

Posteriormente nos dirigiremos al Museo Hacienda de San Cristóbal Polaxtla, el casco está rodeado por un bello jardín y una extensa área verde de 34,870 m2, en la que destaca un bosque de fresnos, un hermoso jaguey y zona de tierras de cultivo. Las piezas que destacan por su número y calidad son: gabinetes del siglo XVIII, relojes, sillones fraileros, pintura colonial, tapicerías europeas y grabados.

A las 17:30 hrs regreso a la ciudad de México.', 'Agroturismo', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales', 0, 'Activo', 'Salidas 2025: Ago 9, 23; Sept 6 | No incluye Alimentos ni bebidas (Chile en Nogada no incluido, favor de considerar 230 pesos por persona más costo de bebidas), Admisión a Hacienda San Cristóbal (Costo de 70 pesos por persona), Cosecha del chile poblano (Costo promedio por kilo 40 pesos) | Fuente: Catálogo Mex-Inca 2025, página 48.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('San Martín Texmelucan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Hacienda San Cristóbal Polaxtla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), id, 1 FROM excursion_activity_types WHERE name='Agroturismo';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), id, 2 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), 'Guía certificado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), 'Chile en Nogada', 230, 230, 0, 'Bebidas no incluidas.');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), 'Admisión a Hacienda San Cristóbal Polaxtla', 70, 70, 0, NULL);
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-chilares-y-cocineras-tradicionales'), 'Cosecha de chile poblano', 40, 40, 0, 'Precio promedio por kilogramo.');

-- Página 49: Ruta del Chile en Nogada: Nogales y cocineras tradicionales
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Ruta del Chile en Nogada: Nogales y cocineras tradicionales', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. San Nicolas de los Ranchos cuya principal producción es la de la Nuez de Castilla.

Se visitará el mirador de Santiago Xalitzintla con una panorámica impresionante de los volcanes, a continuación, se tendrá una caminata por un sendero donde se conocerá las frutas que se utilizan en la elaboración del Chile en Nogada.

Se visitará un espacio donde se nos hablará de la cosecha de la nuez de castilla, sobre el cuidado de los nogales, la cosecha de la nuez y el proceso de pelado que prepara al producto para su venta, cuya principal función es ser ingrediente de la Nogada.

Continuación al centro de San Nicolas de los ranchos donde visitaremos a una Cocinera tradicional que forma parte de las expositoras de la Feria del Chile en Nogada.

Se nos hablará de la elaboración del platillo y por último tendremos el tiempo para la comida.

A las 16:00 hrs regreso a la Ciudad de México.', 'Agroturismo', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales', 0, 'Activo', 'Salidas 2025: Ago 16, 30 | No incluye: Comida a base del chile en nogada considerar costo promedio de $250 | Fuente: Catálogo Mex-Inca 2025, página 49.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('San Nicolás de los Ranchos') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Santiago Xalitzintla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales'), id, 1 FROM excursion_activity_types WHERE name='Agroturismo';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales'), id, 2 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales'), 'Guia');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-chile-en-nogada-nogales-y-cocineras-tradicionales'), 'Comida de Chile en Nogada', 250, 250, 0, 'Costo promedio.');

-- Página 50: Cráteres de Puebla, Perote y Fortaleza de San Carlos
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Cráteres de Puebla, Perote y Fortaleza de San Carlos', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs rumbo a las lagunas del estado de Puebla. Se visitará la laguna de Aljojuca, conocida científicamente como maar, es un cráter volcánico que contiene agua azul celeste de aproximadamente un kilómetro de diámetro, en la temporada de invierno sufre un fenómeno de azuframiento que torna las aguas en verde esmeralda.

Seguiremos a la laguna de Alchichica la mayor de las lagunas con aproximadamente 2 kilómetros de diámetro se encuentra al límite de los estados de Puebla y Veracruz, es una maravilla natural conocida como axalapasco, un enorme cuerpo de agua formada en una montaña de cima plana, se dice que fue un centro ceremonial para las antiguas culturas prehispánicas y que está conectada directamente con el océano, esto debido a la alta salinidad de sus aguas.

Continuaremos a Perote para conocer una tienda tradicional de embutidos artesanales de tipo español donde se podrá comprar productos, como jamón serrano, chorizo de pamplona, quesos ahumados, todos ellos de excelente calidad.

Se dará tiempo para comer, se recomiendan el restaurante “El Cofre” donde la especialidad son las tortas de embutidos y queso de estilo español.

Por último, se visitará de manera panorámica el Fuerte de San Carlos que es una antigua edificación militar del siglo XVIII.

A las 17:00 Hrs regreso a la Ciudad de México.

Fin de los servicios.', 'Ecoturismo', 'Básico', 879, 879, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'crateres-de-puebla-perote-y-fortaleza-de-san-carlos', 0, 'Activo', 'Salidas 2025: Mar 30; Jun 7; Sept 28; Dic 28 | Fuente: Catálogo Mex-Inca 2025, página 50.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Laguna de Aljojuca') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Laguna de Alchichica') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='veracruz' AND lower(d.name)=lower('Perote') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos'), d.id, 4 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='veracruz' AND lower(d.name)=lower('Fortaleza de San Carlos') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos'), 'Guía en el fuerte de San Carlos');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos'), 'Coordinador');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='crateres-de-puebla-perote-y-fortaleza-de-san-carlos'), 'Impuestos');

-- Página 51: Ex Hacienda de Chautla y Val'Quirico
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Ex Hacienda de Chautla y Val''Quirico', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia la Ex Hacienda de Chautla, en el estado de Puebla.

Llegada a la Ex Hacienda de Chautla para hacer un recorrido por los senderos boscosos y por los manantiales que alimentan los lagos.

Uno de sus principales encantos es un pequeño castillo del siglo XIX, que se ubica en el centro de un lago artificial, construido con tabiques rojos, y resguardado por cuatro torres con aplicaciones en color blanco. Es famoso por haber sido escenario para la filmación de películas, series, telenovelas y videos musicales.

Continuación a Val Quirico construido en los vestigios de la hacienda Santa Águeda, en el estado de Tlaxcala. Tiene el aspecto de un pueblo de arquitectura medieval con influencias de las regiones de la Toscana y Umbría (Italia) y de Segovia (España). Aquí se tendrá la tarde libre para comida y actividades en Val Quirico.

A las 18:00 hrs salida a la Ciudad de México.', 'Ecoturismo', 'Básico', 899, 899, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'ex-hacienda-de-chautla-y-valquirico', 0, 'Activo', 'Salidas 2025: Abr 13; Ago 31 | No incluye, admisión a ex hacienda de Chautla, considerar 50 pesos | Fuente: Catálogo Mex-Inca 2025, página 51.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Ex Hacienda de Chautla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Val''Quirico') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='ex-hacienda-de-chautla-y-valquirico'), 'Admisión a Ex Hacienda de Chautla', 50, 50, 0, NULL);

-- Página 52: Huauchinango y Presa Tenango de las Flores
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Huauchinango y Presa Tenango de las Flores', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia el Pueblo Mágico de Huauchinango en el estado de Puebla.

Llegada aproximada a las 11:00 hrs y visita a la presa de Tenango de las Flores para conocer la Casa y árbol de Tizoc, este lugar sirvió de locación para filmar la película TIZOC AMOR INDIO, protagonizada por Pedro Infante y Maria Felix en el año de 1956, paseo en lancha y continuación al mercado de las flores donde se puede comprar plantas de ornato o frutales.

Continuación al Centro de Huauchinango, donde será tendrá tiempo libre para la Comida (no incluida).

Por último, se realizará tour peatonal visitando el Santuario del Señor en su Santo Entierro, Capilla de la Virgen de Guadalupe, la Iglesia de la Asunción y el museo del vestido regional

A las 18:00 hrs regreso a la Ciudad de México.', 'Ecoturismo', 'Básico', 899, 899, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'huauchinango-y-presa-tenango-de-las-flores', 0, 'Activo', 'Salidas 2025: Ene 19; Abr 12; Jun 29; Sept 20 | No incluye paseo en Lancha en Presa Tenango considerar $50 | Fuente: Catálogo Mex-Inca 2025, página 52.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Huauchinango') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Presa Tenango de las Flores') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores'), 'Transportación viaje redondo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores'), 'Recorrido Guiado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='huauchinango-y-presa-tenango-de-las-flores'), 'Paseo en lancha en Presa Tenango', 50, 50, 0, NULL);

-- Página 53: Lagunas de Puebla y Hacienda Tepetlcalli
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Lagunas de Puebla y Hacienda Tepetlcalli', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs rumbo a las lagunas del estado de Puebla. Se visitará la laguna de Aljojuca, conocida científicamente como maar, es un cráter volcánico que contiene agua azul celeste de aproximadamente un kilómetro de diámetro, en la temporada de invierno sufre un fenómeno de azuframiento que torna las aguas en verde esmeralda.

Continuación al Cráter de San Miguel Tecuitlapa, este cráter tuvo agua hasta hace unos años, esta agua se filtró debido a los movimientos telúricos de la región.

Seguiremos a la laguna de Alchichica la mayor de las lagunas con aproximadamente 2 kilómetros de diámetro se encuentra al límite de los estados de Puebla y Veracruz, es una maravilla natural conocida como axalapasco, un enorme cuerpo de agua formada en una montaña de cima plana, se dice que fue un centro ceremonial para las antiguas culturas prehispánicas y que está conectada directamente con el océano, esto debido a la alta salinidad de sus aguas.

Si las condiciones lo permiten se visitará la laguna de San Luis Atexcac.

Continuaremos el paseo para tener una comida en la Hacienda Tepetlcalli y concluir visitando su jardín principal.

A las 17:00 Hrs regreso a la Ciudad de México.', 'Ecoturismo', 'Básico', NULL, NULL, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'lagunas-de-puebla-y-hacienda-tepetlcalli', 0, 'Privado', 'Salidas 2025: Salidas programadas en servicio privado | Fuente: Catálogo Mex-Inca 2025, página 53.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Laguna de Aljojuca') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Laguna de Alchichica') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Cráter de San Miguel Tecuitlapa') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), d.id, 4 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Hacienda Tepetlcalli') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), 'Visita a la laguna de Aljojuca');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), 'Visita a la laguna de Alchichica');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), 'Comida');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='lagunas-de-puebla-y-hacienda-tepetlcalli'), 'Coordinador de grupo');

-- Página 54: Puebla, Cholula y Huejotzingo
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Puebla, Cholula y Huejotzingo', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Huejotzingo.

10:30 hrs. llegada y visita panorámica a la iglesia del Ex convento de San Francisco, tiempo para compra de Conservas y Sidras.

Parada panorámica en la Zona Arqueológica de Cholula.

Continuación a Santa María Tonantzintla, bellísimo templo decorado al más puro estilo barroco indígena y español.

Continuación al Centro de Puebla y tiempo libre para la Comida (Comida No Incluida).

Traslado a la zona cívica 5 de mayo veremos El Centro Expositor y de convenciones de Puebla se ubica en la Unidad Cívica 5 de mayo, en los Fuertes de Loreto y Guadalupe. Sitio de gran importancia histórica, ya que allí se libró la Batalla del 5 de mayo durante la invasión francesa.

Continuamos con un recorrido peatonal visitando la catedral, la capilla del rosario, la calle de los dulces, explicación de la fachada de la casa de los hermanos Serdán, tiempo libre para compras en el Mercado el Parián.

Regreso a las 18:00 hrs.', 'Tour en Ciudad', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'puebla-cholula-y-huejotzingo', 0, 'Privado', 'Salidas 2025: Salidas programadas en servicio privado | Fuente: Catálogo Mex-Inca 2025, página 54.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Puebla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Cholula') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Huejotzingo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo'), 'Recorridos Guiados');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='puebla-cholula-y-huejotzingo'), 'Impuestos');

-- Página 55: Secretos de Puebla - Tour de un día
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Secretos de Puebla - Tour de un día', 'Cita a las 07:40 hrs en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia la ciudad de Puebla.

Llegada a la ciudad de Puebla y nos trasladaremos al teleférico y paseo en un solo sentido (no incluido), después nos dirigiremos al centro para visitar: la zona cívica 5 de mayo veremos El Centro Expositor y de convenciones de Puebla se ubica en la Unidad Cívica 5 de mayo, en los Fuertes de Loreto y Guadalupe. Sitio de gran importancia histórica, ya que allí se libró la Batalla del 5 de mayo durante la invasión francesa.

Continuación al pasaje histórico 5 de mayo mejor conocido como los túneles de Xanenetla, estos son un atractivo que conectan la ciudad con Los Fuertes, un punto alto de la capital poblana donde se disputó la conocida Batalla de Puebla durante la invasión francesa.

Al termino de la visita se trasladará a los pasajeros al centro de puebla donde ser visitará la catedral de Puebla, el Callejón de los dulces y el parían. Tarde libre para compras y comida (no incluida)

Traslado al Museo Internacional Barroco (admisión no incluida) Conoce el museo, primer recinto internacional en México. Cuenta con auditorio, biblioteca, salas de conferencias, espacios al aire libre y área lúdica. visitas a las salas temporales, permanente y Vórtice, así mismo visitaremos la sala de compras, Espacio de venta ubicado en el Museo Internacional de Barroco, con venta y exhibición de piezas de alta calidad elaboradas por manos talentosas de artesanos del estado de Puebla.

18:00 Hrs. regreso a la Ciudad de México.', 'Tour en Ciudad', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'secretos-de-puebla-tour-de-un-dia', 0, 'Privado', 'Salidas 2025: Salidas programadas en servicio privado | No incluye: Admisiones a teleférico, Túneles de Xenenetla, ni a Museo Barroco Considerar: $20 Túneles, $80 Museo del Barroco $30 Teleférico | Fuente: Catálogo Mex-Inca 2025, página 55.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Puebla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Fuertes de Loreto y Guadalupe') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Túneles de Xanenetla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), d.id, 4 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Museo Internacional del Barroco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), 'Transportación Turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), 'Guía de turistas certificado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), 'Túneles de Xanenetla', 20, 20, 0, NULL);
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), 'Museo Internacional del Barroco', 80, 80, 0, NULL);
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='secretos-de-puebla-tour-de-un-dia'), 'Teleférico', 30, 30, 0, NULL);

-- Página 56: Ruta del Café en Xicotepec
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Ruta del Café en Xicotepec', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs. hacia el Pueblo Mágico de Xicotepec de Juárez localizado en la Sierra Norte de Puebla.

Se visitará una finca cafetalera (recorrido no incluido) para conocer el proceso que tiene el beneficio del café: desde el cultivo, la cosecha, el secado y el tostado. También se conocerá una parcela donde se cultiva el café y se explicará lo que es una cata de café. Continuando con el recorrido se recorrerá el bosque de niebla hacia un mirador con una vista espectacular de la barranca de la presa Tenango. Por último, se tendrá degustación de café, acompañada de galletas de la región.

Continuación al centro de Xicotepec donde conoceremos la Monumental Virgen de Guadalupe, este atractivo es sitio preferido de peregrino y amantes de la fotografía al ser un lugar con la mejor vista panorámica del Pueblo.

Traslado al centro de Xicotepec donde se realizará la comida (no incluida). Por último, se realizará un recorrido guiado por el centro del Pueblo Mágico visitando la Parroquia de San Juan Bautista, Plaza de la Constitución, zona arqueológica de Xochipila y el Museo de Carranza.

Tiempo libre. A las 17:00 regreso a la ciudad de México.', 'Ecoturismo', 'Básico', 899, 899, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'ruta-del-cafe-en-xicotepec', 0, 'Activo', 'Salidas 2025: Feb 22; May 17; Ago 31; Dic 7 | No incluye: Experiencia visita a la finca Cafetalera, esta tiene un costo de 300 pesos que incluye, recorrido por el antiguo beneficio del Café, visita al bosque mesófilo y cafetales, cata de café y degustación. | Fuente: Catálogo Mex-Inca 2025, página 56.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Xicotepec de Juárez') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec'), id, 3 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec'), 'Transporte viaje redondo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec'), 'Guía certificado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-cafe-en-xicotepec'), 'Experiencia en finca cafetalera', 300, 300, 0, 'Incluye recorrido, bosque mesófilo, cafetales, cata y degustación.');

-- Página 57: Villa Iluminada y sabores italianos
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Villa Iluminada y sabores italianos', 'Cita a las 9:40 hrs en Florencia No.70 esquina con Liverpool, para salir a las 10:00 hrs hacia Atlixco de las Flores reconocido como un importante productor agrícola y floricultor a nivel nacional e internacional.

Primero visitaremos el mítico pueblo de Chipilo, un sitio que se formó con base a la promesa de riqueza que hizo el presidente Porfirio Díaz a los pobladores de una pequeña villa del norte de Italia, conoceremos la historia de la migración italiana a México, aquí se puede disfrutar de Gelato y comprar productos de origen lácteo que se producen en la región.

Tiempo libre para comer en Chipilo para probar la comida de origen italiano que caracteriza a esta región.

A continuación, se visitará es el Jardín Mágico, aquí se tendrá tiempo para realizar compras en la sección que corresponde al Vivero o también visitar el Jardín botánico (admisión no incluida) donde se exhiben varias esculturas adornadas con flores y distintas variedades de plantas y flores.

Continuación a Atlixco, como ya es tradición, se colocan miles de luces navideñas que adornan las calles de Atlixco y convierten a este Pueblo Mágico en una Villa Iluminada, un lugar donde se puede vivir el auténtico espíritu navideño. Se tendrá tiempo para recorrer sus calles iluminadas.

A las 20:00 hrs regreso a la ciudad de México.', 'Tour de Ciudad', 'Básico', 879, 879, '10:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'villa-iluminada-y-sabores-italianos', 0, 'Activo', 'Salidas 2025: Nov 29; Dic 6, 13, 20, 27 | Fuente: Catálogo Mex-Inca 2025, página 57.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Chipilo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Atlixco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos'), id, 3 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos'), 'Guía en Atlixco');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos'), 'Coordinador de Grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='villa-iluminada-y-sabores-italianos'), 'Impuestos');

-- Página 58: Zacatlán y Valle de Piedras Encimadas
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Zacatlán y Valle de Piedras Encimadas', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia el Valle de Piedras Encimadas en el estado de Puebla.

Visita al Valle de Piedras Encimadas recorreremos este lugar para observar las diferentes formaciones rocosas.

Continuación al pueblo mágico de Zacatlán para visitar el mural que se encuentra a un costado de la barranca de los Jilgueros, en este mural elaborado con azulejos se narra la historia y aspectos importantes de la historia de Zacatlán.

Tiempo libre para la comida (no incluido).

Por último, se visitará el reloj floral, la Parroquia de San Pedro, el Exconvento Franciscano. Tiempo libre para comprar pan de queso, vinos de frutas de la región, rompopes, sidras y refresco de manzana artesanal.

Un atractivo que se recomienda visitar es el callejón del hueso, una serie nuevos vitromurales que narran momentos históricos de la vida de Zacatlán, creados por las manos artesanas de los artistas de Zacatlán.

A las 18:00 regreso a la Ciudad de México.', 'Ecoturismo', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'zacatlan-y-valle-de-piedras-encimadas', 0, 'Activo', 'Salidas 2025: Ene 5; Mar 23; May 24; Nov 8 | Fuente: Catálogo Mex-Inca 2025, página 58.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Zacatlán') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Valle de Piedras Encimadas') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas'), 'Recorridos Guiados');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='zacatlan-y-valle-de-piedras-encimadas'), 'Impuestos');

-- Página 59: Ruta de las Berries y Cholula
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Ruta de las Berries y Cholula', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Huejotzingo el estado de Puebla.

Se visita un vivero donde tienen cultivo de Zarzamora y Frambuesas, al llegar nos recibirán con un desayuno a base de Atole de Frambuesa, acompañado de tamal de zarzamora, 2 sopes y gelatina.

Continuaremos a la zona de cultivo donde nos explicarán sobre su cuidado y la cosecha, también nos darán un domo de 125gr aprox. para cultivar nuestra blue principalmente son Zarzamora y Frambuesas

Continuación a un Apiario donde se nos explicará de la miel y la importancia de la protección de las abejas.

Por último, Visitaremos Cholula, ciudad que fue levantada sobre los cimientos de una importante urbe indígena en donde se edificaron diversos templos y adoratorios, sobre los cuales más tarde se construyeron templos católicos.

A las 18:00 regreso a la Ciudad de México.', 'Agroturismo', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'ruta-de-las-berries-y-cholula', 0, 'Privado', 'Salidas 2025: Salidas programadas en servicio privado | Fuente: Catálogo Mex-Inca 2025, página 59.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Huejotzingo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Cholula') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula'), id, 1 FROM excursion_activity_types WHERE name='Agroturismo';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula'), id, 2 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula'), 'Recorrido de Berries', 180, 180, 0, 'Incluye desayuno y domo de berries de 125 g.');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-y-cholula'), 'Recorrido en apiario', 100, 100, 0, 'Incluye equipo de protección.');

-- Página 60: Ruta de las Berries, Miel y Sidras
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Ruta de las Berries, Miel y Sidras', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia Huejotzingo el estado de Puebla.

Se visitará un vivero de cultivo de Zarzamora y Frambuesas, al llegar nos recibirán con un desayuno a base de Atole de Frambuesa, acompañado de tamal de zarzamora, 2 sopes y gelatina. Continuaremos a la zona de cultivo donde nos explicarán sobre su cuidado y la cosecha, también nos darán un domo de 125 gr aprox. para cultivar nuestra berrie principalmente son Zarzamora y Frambuesas.

Continuación a un Apiario donde se nos explicará características de la producción de miel y la importancia de la protección de las abejas. A continuación, se nos proporcionará equipo de seguridad para visitar el apiario.

Por último, visitaremos Huejotzingo comunidad tiene 800 años de historia y es considerada como “cuna de la evangelización”.

Se tendrá tiempo libre para la comida, y para visitar el Ex Convento de San Miguel Arcángel la primera construcción franciscana del siglo XVI catalogada como Patrimonio Mundial de la UNESCO.

Por último se visitará una bodega de Sidras donde tendremos degustación de sidras preparadas con productos de la región.

A las 18:00 regreso a la Ciudad de México.', 'Agroturismo', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'ruta-de-las-berries-miel-y-sidras', 0, 'Activo', 'Salidas 2025: Jun 21,28; Jul 12; Ago 3, 16 | No incluye admisiones: Recorrido de Berries: tiene un costo de $250 que incluye desayuno a base de Atole de Frambuesa, acompañado de tamal de zarzamora, 2 sopes y gelatina y domo para llevar su Berry de 125 gramos. Recorrido en Apiario: tiene un costo de $150 que incluye explicación del apiario, conocer el apiario con equipo de protección. | Fuente: Catálogo Mex-Inca 2025, página 60.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Huejotzingo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras'), id, 1 FROM excursion_activity_types WHERE name='Agroturismo';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras'), id, 2 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras'), 'Guía en Huejotzingo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras'), 'Recorrido de Berries', 250, 250, 0, 'Incluye desayuno y domo de berries de 125 g.');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-las-berries-miel-y-sidras'), 'Recorrido en apiario', 150, 150, 0, 'Incluye equipo de protección.');

-- Página 61: Valle de Catrinas en Atlixco
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Valle de Catrinas en Atlixco', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs hacia Atlixco de las Flores reconocido como un importante productor agrícola y floricultor a nivel nacional e internacional.

Visitaremos los campos de cempasúchil engalanados por bellas esculturas de calaveras que reflejan el misterio de la temporada se dará tiempo para compra de flores y toma de fotos ó videos.

Continuación al Centro histórico de Atlixco donde recorreremos sus calles para apreciar las calaveras monumentales elaboradas con la tradicional técnica de cartonería, se podrán apreciar personajes cómo El Charro Negro, El Diablito de San Miguel, Charro de a Pie, El Tecuani, entre otros, que se encontrarán en lugares cómo El Panteón el centro de convenciones y el boulevard de Ferrocarriles, entre otros.

Al término del recorrido guiado se tendrá tiempo libre para para la comida (no incluida).

A las 15:40 hrs salida a Chipilo un sitio que se formó con base a la promesa de riqueza que hizo el presidente Porfirio Díaz a los pobladores de una pequeña villa del norte de Italia, en este lugar se recomienda comprar productos lácteos elaborados en la región y degustar de un auténtico Gelato.

A las 17:00 hrs abordaremos la unidad y regresaremos a la Ciudad de México.', 'Ciudad', 'Básico', 879, 879, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'valle-de-catrinas-en-atlixco', 0, 'Activo', 'Salidas 2025: Oct 18, 25, 26 | Fuente: Catálogo Mex-Inca 2025, página 61.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Atlixco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Chipilo') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco'), 'Recorrido Guiado en Atlixco');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco'), 'Coordinador de Grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valle-de-catrinas-en-atlixco'), 'Impuestos');

-- Página 62: Val'Quirico y Villa Iluminada en Atlixco
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='puebla'), 'Val''Quirico y Villa Iluminada en Atlixco', 'Cita 09:40 hrs en Calle Florencia 70 esquina con Liverpool, Col Juarez, para salir 10:00 hrs. hacia Val'' Quirico, construido en los vestigios de la hacienda Santa Águeda, en el estado de Tlaxcala. Tiene el aspecto de un pueblo de arquitectura medieval con influencias de las regiones de la Toscana y Umbría (Italia) y de Segovia (España). Aquí se tendrá la tarde libre para comida y actividades en Val ´Quirico.

A las 15:00 hrs continuaremos nuestra visita hacía a Atlixco, como ya es tradición, se colocan miles de luces navideñas que adornan las calles de Atlixco y convierten a este Pueblo Mágico en una Villa Iluminada, un lugar donde se puede vivir el auténtico espíritu navideño. Se tendrá tiempo para recorrer sus calles iluminadas.

19:30 hrs Regreso a la Ciudad de México', 'Ciudad', 'Básico', NULL, NULL, '10:00', 'Calle Florencia 70 esquina con Liverpool, Col Juarez', NULL, NULL, NULL, NULL, 'valquirico-y-villa-iluminada-en-atlixco', 0, 'Privado', 'Salidas 2025: Salidas programadas en servicio privado | El encabezado indica 08:00, pero el itinerario indica salida a las 10:00; se guardó 10:00. | Fuente: Catálogo Mex-Inca 2025, página 62.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Val''Quirico') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Atlixco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco'), 'Visita a Val'' Quirico');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco'), 'Visita a Atlixco');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-y-villa-iluminada-en-atlixco'), 'Impuestos');

-- Página 63: Taller de Muñeca Lelé en Amealco
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='queretaro'), 'Taller de Muñeca Lelé en Amealco', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia el municipio de Amealco de Bonfil que se localiza en el estado de Querétaro.

Amealco, pueblo mágico es considerado la Capital de la "Muñeca Otomí” también conocida como “Muñeca Lele” que tienen su origen en las manos artesanas de las mujeres otomíes asentadas en este municipio, se han vuelto tan popular que se puede conseguir en muchos puntos turísticos del país y tiendas en el extranjero.

Continuación un taller que se ubica en la Localidad de San Ildefonso Tultepec para conocer el proceso de elaboración de esta icónica muñeca y cómo fue que cambió la vida de las mujeres otomíes de la región, se les dará el material para realizar su muñeca.

Continuación se visitará la muñeca monumental que se encuentra en la localidad de Santiago Mezquititlán.

Continuación al centro de Amealco donde se podrá visitar la Parroquia de Santa María de Amealco, el corredor artesanal y el museo de la muñeca.

Continuación al Pueblo Mágico de Aculco cuyo nombre actual proviene de la lengua náhuatl y significa “lugar donde tuerce el agua”. Se tendrá la tarde libre para la comida (no incluida) y para visitar la parroquia de San Jerónimo, el manantial ojo de agua donde se encuentran los antiguos lavaderos públicos, sus calles empedradas y sus tiendas de quesos.

Regreso a las 18:00 hrs a la Ciudad de México.', 'Tour en Ciudad', 'Básico', 879, 879, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'taller-de-muneca-lele-en-amealco', 0, 'Activo', 'Salidas 2025: Ene 12; May 25; Ago 23; Dic 28 | No incluye actividad de elaboración de Muñeca, tiene un costo de $150 pesos por persona incluye material para realizar su muñeca. | El encabezado dice Estado de México, pero Amealco pertenece a Querétaro y el paseo está en la sección Querétaro; se asignó Querétaro. | Fuente: Catálogo Mex-Inca 2025, página 63.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Amealco de Bonfil') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('San Ildefonso Tultepec') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Santiago Mezquititlán') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), d.id, 4 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='estado-de-mexico' AND lower(d.name)=lower('Aculco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), id, 3 FROM excursion_activity_types WHERE name='Taller artesanal';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), 'Transportación turística de primera');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), 'Visita a taller donde se elabora la muñeca Lelé');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='taller-de-muneca-lele-en-amealco'), 'Taller para elaborar Muñeca Lelé', 150, 150, 0, 'Incluye material.');

-- Página 64: Minero por un día
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='queretaro'), 'Minero por un día', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia San Juan del Río, Querétaro.

Se visitará la localidad la Trinidad donde se encuentran las minas de ópalo de Querétaro. Se realizará el recorrido de las minas de ópalo donde primero abordaremos una unidad especial que nos llevara hasta la mina El Redentor aquí tendremos una amplia explicación de lo que es el ópalo, los diferentes tipos, maneras de extracción y métodos de búsqueda, al término de la explicación se les entrega un martillo de punta fina para la búsqueda de su propio ópalo mismos que se pueden llevar. se continuará al taller donde el artesano explicará el proceso de pulido y montaje para convertirlos en aretes, anillos, pendientes, pulseras y más., se tendrá el tiempo para la compra de minerales.

Al termino traslado al Pueblo mágico de Tequisquiapan, famoso por la elaboración de artesanías del lugar, además podrá encontrarás quesos y vinos típicos de la región.

18:00 hrs. Regreso a la Ciudad de México.

Fin de los servicios.', 'Ecoturismo', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'minero-por-un-dia', 0, 'Privado', 'Salidas 2025: Salidas programadas en servicio privado | No incluye admisión al recorrido de las minas de Ópalo, considerar 175 pesos por adulto. | Fuente: Catálogo Mex-Inca 2025, página 64.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='minero-por-un-dia');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='minero-por-un-dia');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='minero-por-un-dia');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='minero-por-un-dia');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='minero-por-un-dia'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('San Juan del Río') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='minero-por-un-dia'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('La Trinidad') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='minero-por-un-dia'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Tequisquiapan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='minero-por-un-dia'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='minero-por-un-dia'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='minero-por-un-dia'), id, 3 FROM excursion_activity_types WHERE name='Aventura';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='minero-por-un-dia'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='minero-por-un-dia'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='minero-por-un-dia'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='minero-por-un-dia'), 'Recorrido por las minas de ópalo', 175, NULL, 0, NULL);

-- Página 65: Safari en Bernal
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='queretaro'), 'Safari en Bernal', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia el Pueblo Mágico de Bernal en el estado de Querétaro.

Llegada a la Casa Museo del Dulce, y se tendrá tiempo para comprar dulces región.

Continuaremos a la Peña de Bernal para realizar un recorrido en safari (no incluido) por las faldas de la Peña, donde apreciaremos pinturas rupestres, cuevas, miradores, representaciones de fauna silvestre en tamaño natural.

Al termino tiempo libre para disfrutar de este maravillo Pueblo Mágico y para comer (no incluido).

Continuación a Tequisquiapan lugar donde se concentra la artesanía que se elabora en todo el estado de Querétaro, cestería, repujado, textiles, barro, cerámica, plata, metales, ópalos, etc.

18:00 regreso a la Ciudad de México.

Fin de los servicios.', 'Ecoturismo', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'safari-en-bernal', 0, 'Privado', 'Salidas 2025: Salidas programadas en servicio privado | No incluye recorrido al safari en Bernal, este tiene un costo de 200 pesos por persona ni al museo del dulce, considerar 25 pesos por persona. | Fuente: Catálogo Mex-Inca 2025, página 65.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='safari-en-bernal');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='safari-en-bernal');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='safari-en-bernal');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='safari-en-bernal');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='safari-en-bernal'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Bernal') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='safari-en-bernal'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Tequisquiapan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='safari-en-bernal'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='safari-en-bernal'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='safari-en-bernal'), id, 3 FROM excursion_activity_types WHERE name='Observacion de fauna';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='safari-en-bernal'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='safari-en-bernal'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='safari-en-bernal'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='safari-en-bernal'), 'Safari en Bernal', 200, 200, 0, NULL);
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='safari-en-bernal'), 'Museo del Dulce', 25, 25, 0, NULL);

-- Página 66: Ruta de la Cerveza y el Queso
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='queretaro'), 'Ruta de la Cerveza y el Queso', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 7:00 hrs.

De camino a nuestro primer punto, se pasará a desayunar (desayuno no incluido, para posteriormente llegar a la fábrica de cerveza donde tendremos un recorrido guiado por las instalaciones para conocer el proceso de elaboración de la Cerveza. Al término se tendrá degustación de 3 tipos de cerveza.

A las 11:30 hrs continuación a Tequisquiapan, tiempo libre para comer (no incluido), y recorrer el centro, su jardín central, la parroquia, degustar pan de queso, nieve de vino tinto o bien para realizar compras de artesanías.

A las 15:30 hrs salida para visitar una Cava de Quesos donde conocerán el proceso de elaboración de queso y derivados de la leche, el proceso de maduración de quesos a una profundidad de 5 metros. Finalmente se realizará degustación de 5 tipos de quesos combinados con pan, ate, fruta seca, miel y pan artesanal.

A las 17:00hrs regreso a la Ciudad de México.', 'Tour en Ciudad', 'Básico', 1199, NULL, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'ruta-de-la-cerveza-y-el-queso', 0, 'Activo', 'Salidas 2025: Mar 8; Jun 22; Sept 21; Dic 7 | Nota: En esta Ruta no se puede llevar niños ni menores de edad. Para la visita de la planta de Cerveza se requiere el uso de calzado cerrado; no se permite acceso al área de fabrica sandalias, huaraches, zapatillas etc. | Fuente: Catálogo Mex-Inca 2025, página 66.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Tequisquiapan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Cava de Quesos') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), id, 3 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), 'Visita a la Planta Cervecera');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), '3 degustaciones de Cerveza artesanal');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), 'Vaso cervecero de Regalo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), 'Visita a Cava de Quesos');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-de-la-cerveza-y-el-queso'), 'Impuestos');

-- Página 67: Ruta del Vino y el Queso
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='queretaro'), 'Ruta del Vino y el Queso', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia la Finca de Vinos, cuya especialidad son los vinos espumosos.

Arribo 11:30 a Finca Vitivinícola FREIXENET. Recorrido guiado por las instalaciones de la fábrica, las explicaciones serán por parte de esta sobre el proceso de elaboración de sus productos, visita a las cavas que se encuentra a 25 metros de profundidad. Tiempo libre para compras en la tienda de la fábrica y degustación de vino espumoso (solo Adultos).

A la 13:20 hrs salida a Quesos Bocanegra donde se tendrá una plática para conocer el proceso de elaboración de queso y derivados de la leche, continuación a Cava donde apreciaremos el proceso de maduración de quesos. Finalmente se realizará degustación de 5 tipos de quesos.

Salida hacia el Pueblo Mágico de Bernal en donde tendremos tiempo Libre para comida y actividades. Se puede Visitar las Faldas de la Peña, recorrer las calles empedradas, realizar un paseo en el tranvía o un recorrido safari por las faldas de la peña (actividades y comida, no incluidas).

A las 18:00 regreso a la ciudad de México.', 'Tour en Ciudad', 'Básico', 1199, 1149, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'ruta-del-vino-y-el-queso', 0, 'Activo', 'Salidas 2025: May 31; Junio 29, Ago 30; Nov 30 | Nota Se consideran menores de 3 a 9 años, no les incluye de gustación de Vino ni copa se les incluye un sobrevenir. A partir de 10 años ya pagan como adultos. No incluye degustación de Vino ni copa para menores de edad, del rango de 10 años a 17 años se les incluye un souvenir. | Fuente: Catálogo Mex-Inca 2025, página 67.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Freixenet México') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Quesos Bocanegra') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Bernal') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), id, 3 FROM excursion_activity_types WHERE name='Degustacion';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), 'Admisión a Freixenet');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), 'Copa conmemorativa');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), 'Admisión a Quesos Bocanegra');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='ruta-del-vino-y-el-queso'), 'Impuestos');

-- Página 68: Bubbles Fest 2025
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='queretaro'), 'Bubbles Fest 2025', 'Cita a las 08:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 09:00 hrs. hacia la Fica de vinos Sala Vive.

En ruta se realizará una parada técnica para almorzar. Se tendrá 45 minuto para almorzar.

Llegada a las 13:00 hrs al Bubbles Fest el Festival más grande de Vino Espumoso de México y celebra con la mejor música en Freixenet México.

Al llegar se nos dará una copa conmemorativa del evento y cuponera para canjear 6 degustaciones en la Zona de Burbujas que exhibe más de 100 etiquetas de vino espumoso mexicano y de las mejores regiones vinícolas del mundo.

Es una excelente oportunidad para disfrutar de una amplia variedad de vinos espumosos, aprender sobre su proceso de elaboración y participar en actividades relacionadas con la cultura del vino.

El evento incluye talleres acerca de la cultura del vino, música de Bandas y DJs en vivo y la oportunidad de disfrutar del paisaje de los viñedos de Freixenet en Querétaro,

A las 21:00 regreso a la ciudad de México.', 'Tour en Ciudad', 'Básico', 1649, 1249, '09:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'bubbles-fest-2025', 0, 'Activo', 'Salidas 2025: 29 marzo | Nota: No se acepta a menores de 12 años, de 12 a 17 años se considera Junior y solo incluye acceso al evento y un souvenir (cilindro conmemorativo) | El encabezado indica 08:00, pero el itinerario señala salida a las 09:00; se guardó 09:00. | Fuente: Catálogo Mex-Inca 2025, página 68.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='bubbles-fest-2025');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='bubbles-fest-2025');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='bubbles-fest-2025');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='bubbles-fest-2025');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='bubbles-fest-2025'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='queretaro' AND lower(d.name)=lower('Freixenet México - Sala Vivé') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='bubbles-fest-2025'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='bubbles-fest-2025'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='bubbles-fest-2025'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='bubbles-fest-2025'), 'Admisión al Evento Bubbles Fest');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='bubbles-fest-2025'), 'Copa conmemorativa (solo Adultos)');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='bubbles-fest-2025'), '6 degustaciones (solo Adultos)');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='bubbles-fest-2025'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='bubbles-fest-2025'), 'Impuestos');

-- Página 69: Tlaxcala, Tlaxco y la Barca de la Fe
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='tlaxcala'), 'Tlaxcala, Tlaxco y la Barca de la Fe', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia el estado de Tlaxcala.

Visitaremos la Plaza de la Constitución de la ciudad de Tlaxcala, frente al Portal Grande y traslado a los Murales del Palacio de Gobierno realizados por el maestro Desiderio Hernández Xochitiotzin y que narran la historia de Tlaxcala desde la llegada del hombre americano al Estrecho de Bering hasta el Porfiriato. A continuación, visita y explicación del antiguo convento franciscano y actual Catedral de la Virgen de la Asunción, construcción del siglo XVI y considerado uno de los 4 primeros conventos franciscanos en América. Continuamos con la visita panorámica y explicación de la Plaza de Toros Jorge Aguilar “El Ranchero”, una de las primeras plazas de toros en el país considerada dentro de las más bellas del mundo.

Tiempo libre para Comer (comida no incluida).

Salida a el Pueblo Mágico de Tlaxco, se visitará el centro para conocer un taller de madera y la parroquia de San Agustín Tlaxco. A continuación, se seguirá a la localidad de Buenavista para conocer la Barca de la Fe, una peculiar iglesia católica cuya estructura en forma de barco se justifica por su patrón San Andrés Apóstol, quien era pescador.

A las 18:00 Regreso a la Ciudad de Mexico', 'Tour en Ciudad', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'tlaxcala-tlaxco-y-la-barca-de-la-fe', 0, 'Consultar', 'Salidas 2025: no especificadas en el catálogo | Fuente: Catálogo Mex-Inca 2025, página 69.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Tlaxcala') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Tlaxco') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Barca de la Fe') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe'), 'Transportación redonda desde la Ciudad de México');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe'), 'Recorridos Guiados');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tlaxcala-tlaxco-y-la-barca-de-la-fe'), 'Impuestos');

-- Página 70: Mina de Tiza, Barca de la Fe y Tlaxcala
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='tlaxcala'), 'Mina de Tiza, Barca de la Fe y Tlaxcala', 'Cita a las 06:40 am en Calle Florencia 70, esquina con Liverpool para salir hacía el estado de Tlaxcala en donde se visitaran las Minas de Tiza.

A la llegada descenderemos por un sendero hacía las minas de tiza, acompañado de un guía local, donde se podrá admirar formaciones rocosas impresionantes y sumergirse en la historia de la extracción de este mineral versátil, se tendrá tiempo para visitar la mina donde se podrán tomar fotos, videos, disfrutando de los maravillosos escenarios que ofrece.

Posteriormente traslado a la localidad de Buenavista para conocer la Barca de la Fe, una peculiar iglesia católica cuya estructura en forma de barco se justifica por su patrón San Andrés Apóstol, quien era pescador, donde también se tendrá una platica y degustación de productos de maíz azul.

Salida a Tlaxcala, visitaremos la Plaza de la Constitución de la ciudad de Tlaxcala, frente al Portal Grande y traslado a los Murales del Palacio de Gobierno realizados por el maestro Desiderio Hernández Xochitiotzin y que narran la historia de Tlaxcala desde la llegada del hombre americano al Estrecho de Bering hasta el Porfiriato.

A las 17:00 hrs regreso a CDMX', 'Tour en Ciudad', 'Básico', 879, 879, '08:00', 'Calle Florencia 70, esquina con Liverpool', NULL, NULL, NULL, NULL, 'mina-de-tiza-barca-de-la-fe-y-tlaxcala', 0, 'Activo', 'Salidas 2025: Abr 13; Jun 1; Sept 21 | No incluye: Entrada a mina, considerar $20 pesos. | Fuente: Catálogo Mex-Inca 2025, página 70.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Minas de Tiza') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Barca de la Fe') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Tlaxcala') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), 'Transportación turística redonda');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), 'Recorrido guiado en mina de tiza');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), 'Seguro abordo de unidad');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='mina-de-tiza-barca-de-la-fe-y-tlaxcala'), 'Admisión a Mina de Tiza', 20, 20, 0, NULL);

-- Página 71: Cacaxtla y Tlaxcala
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='tlaxcala'), 'Cacaxtla y Tlaxcala', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia el estado de Tlaxcala.

La Zona Arqueológica de Cacaxtla en el estado de Tlaxcala que es la zona arqueológica con la mayor cantidad de pintura mural en Mesoamérica y que maravilla por su estado de conservación. Tiene cerca de 1,300 años de antigüedad. Visita y explicación de la Zona Arqueológica de Cacaxtla.

Salida a Tlaxcala, al llegar Visitaremos la Basílica de la Virgen de Ocotlán, que resalta por su fachada y sus torres de argamasa blanca y su interior de estilo barroco, es una joya de gran belleza. A continuación, visita y explicación del antiguo convento franciscano y actual Catedral de la Virgen de la Asunción, construcción del siglo XVI y considerado uno de los 4 primeros conventos franciscanos en América. Continuamos con la visita panorámica y explicación de la Plaza de Toros Jorge Aguilar El Ranchero, una de las primeras plazas de toros en el país considerada dentro de las más bellas del mundo. Tiempo libre Para comer (no incluido).

A las 18:00 hrs. regreso a la Ciudad de México.', 'Tour en Ciudad', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'cacaxtla-y-tlaxcala', 0, 'Privado', 'Salidas 2025: Programadas en servicios privado | No incluye admisión a Cacaxtla, costo Adulto 90 pesos | Fuente: Catálogo Mex-Inca 2025, página 71.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Cacaxtla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Tlaxcala') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Basílica de Ocotlán') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala'), 'Guía');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala'), 'Conductor de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='cacaxtla-y-tlaxcala'), 'Admisión a Cacaxtla', 90, NULL, 0, NULL);

-- Página 72: Val'Quirico y Rancho de Lavanda
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='tlaxcala'), 'Val''Quirico y Rancho de Lavanda', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 08:00 hrs. hacia el Rancho de lavanda San Martín, en el estado de Puebla.

El Rancho San Martín es una fábrica de aceites esenciales donde podremos conocer el proceso de extracción de aceites, provenientes de plantas como la lavanda, el romero, pino, entre muchas otras más. Se dará tiempo libre para subir a los invernaderos y compras.

Continuación a Val Quirico construido en los vestigios de la hacienda Santa Águeda, en el estado de Tlaxcala. Tiene el aspecto de un pueblo de arquitectura medieval con influencias de las regiones de la Toscana y Umbría (Italia) y de Segovia (España). Aquí se tendrá la tarde libre para comida y actividades en ValQuirico.

A las 18:00 hrs salida a la Ciudad de México.', 'Tour en Ciudad / Ecoturismo', 'Básico', 899, 899, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'valquirico-y-rancho-de-lavanda', 0, 'Activo', 'Salidas 2025: Ene 4; Feb 9; Mar 30; May 10; Jul 13; Sept 20; Oct 26; Nov 23; Dic 21 | Fuente: Catálogo Mex-Inca 2025, página 72.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='puebla' AND lower(d.name)=lower('Rancho de Lavanda San Martín') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Val''Quirico') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda'), id, 3 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda'), 'Transportación redonda desde la CDMX');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda'), 'Visita al Rancho de Lavanda');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda'), 'Visita Val Quirico');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda'), 'Impuestos');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-y-rancho-de-lavanda'), 'Coordinador de grupo');

-- Página 73: Santuario de Luciérnagas en Tlaxcala entre semana
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='tlaxcala'), 'Santuario de Luciérnagas en Tlaxcala entre semana', 'Cita a las 09:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 010:00 hrs. hacia Tlaxcala para visitar el santuario de Luciérnagas.

Al llegar visitaremos la basílica de la Virgen de Ocotlán que resalta por su fachada y sus torres de argamasa blanca y su interior estilo barroco de gran belleza, así como el Camerín de la virgen.

A continuación visita y explicación del antiguo convento franciscano y actual Catedral de la Virgen de la Asunción, construcción del siglo XVI y considerado uno de los 4 primeros conventos franciscanos en América.

Continuaremos con la visita panorámica y explicación de la Plaza de Toros Jorge Aguilar “El Ranchero”, una de las primeras plazas de toros en el país considerada dentro de las más bellas del mundo.

Se dará tiempo libre para la comida en el centro de Tlaxcala.

A las 16:30 hrs salida hacía Hacienda Santa Cruz Tepozontitla, donde podremos visitar su pequeña granja, su Museo Comunitario y degustación de Pulque.

A continuación, salida en dirección al Santuario de las Luciérnagas donde se apreciará, por los senderos, este magnífico espectáculo natural acompañado con las narraciones representativas del sitio, al culminar esta actividad regreso allá Ciudad de México.

Llegada aproximada a las 00:00 hrs.', 'Ecoturismo', 'Básico', NULL, NULL, '10:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'santuario-de-luciernagas-en-tlaxcala-entre-semana', 0, 'Privado', 'Salidas 2025: programadas en servicio privado | No incluye: Admisión al santuario, considerar el costo de $300 que incluye admisión al santuario, recorrido explicado en el santuario, café y pan. | El PDF muestra “010:00”; se interpretó como 10:00. | Fuente: Catálogo Mex-Inca 2025, página 73.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Tlaxcala') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Hacienda Santa Cruz Tepozontitla') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Santuario de las Luciérnagas') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana'), id, 3 FROM excursion_activity_types WHERE name='Observacion de fauna';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana'), 'Recorrido Guiado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='santuario-de-luciernagas-en-tlaxcala-entre-semana'), 'Admisión al Santuario de las Luciérnagas', 300, 300, 0, 'Incluye recorrido explicado, café y pan.');

-- Página 74: Luciérnagas en Tlaxcala
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='tlaxcala'), 'Luciérnagas en Tlaxcala', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 8:00 hrs. hacia Tlaxcala para visitar el santuario de Luciérnagas.

Salida hacía el estado de Tlaxcala en donde primero se visitarán las Minas de Tiza. A la llegada descenderemos por un sendero hacía las minas de tiza, acompañado de un guía local, donde se podrá admirar formaciones rocosas impresionantes y sumergirse en la historia de la extracción de este mineral versátil, se tendrá tiempo para visitar la mina donde se podrán tomar fotos, videos, disfrutando de los maravillosos escenarios que ofrece.

Continuación al centro de Tlaxcala, visitaremos la Plaza de la Constitución de la ciudad de Tlaxcala, frente al Portal Grande y Palacio de Gobierno donde hay una serie de murales realizados por el maestro Desiderio Hernández Xochitiotzin y que narran la historia de Tlaxcala desde la llegada del hombre americano al Estrecho de Bering hasta el Porfiriato.

Continuaremos con la visita panorámica y explicación de la Plaza de Toros Jorge Aguilar “El Ranchero”, una de las primeras plazas de toros en el país considerada dentro de las más bellas del mundo.

Se dará tiempo libre para la comida en el centro de Tlaxcala.

A las 16:30 hrs salida en dirección al Santuario de las Luciérnagas donde se apreciará, por los senderos, este magnífico espectáculo natural acompañado con las narraciones representativas del sitio, al culminar esta actividad regreso a la Ciudad de México.

Llegada aproximada a las 00:00 hrs', 'Ecoturismo', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'luciernagas-en-tlaxcala', 0, 'Privado', 'Salidas 2025: Programadas en servicio privado | No incluye Admisión a minas de Tiza, tiene un costo de $20 admisión al santuario, considerar $300.00 por persona | Fuente: Catálogo Mex-Inca 2025, página 74.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Minas de Tiza') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Tlaxcala') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), d.id, 3 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Santuario de las Luciérnagas') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), id, 1 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), id, 2 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), id, 3 FROM excursion_activity_types WHERE name='Observacion de fauna';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), 'Transportación turística');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), 'Guía certificado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), 'Coordinador');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), 'Admisión a Minas de Tiza', 20, 20, 0, NULL);
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='luciernagas-en-tlaxcala'), 'Admisión al Santuario de las Luciérnagas', 300, 300, 0, NULL);

-- Página 75: Minas de Tiza y Val'Quirico
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='tlaxcala'), 'Minas de Tiza y Val''Quirico', 'Cita a las 07:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 8:00 hrs. hacia Tlaxcala para visitar el santuario de Luciérnagas.

Salida hacía el estado de Tlaxcala en donde primero se visitarán las Minas de Tiza. A la llegada descenderemos por un sendero hacía las minas de tiza, acompañado de un guía local, donde se podrá admirar formaciones rocosas impresionantes y sumergirse en la historia de la extracción de este mineral versátil, se tendrá tiempo para visitar la mina donde se podrán tomar fotos, videos, disfrutando de los maravillosos escenarios que ofrece.

Continuación a Val Quirico construido en los vestigios de la hacienda Santa Águeda, en el estado de Tlaxcala. Tiene el aspecto de un pueblo de arquitectura medieval con influencias de las regiones de la Toscana y Umbría (Italia) y de Segovia (España). Aquí se tendrá la tarde libre para comida y actividades en Val ’Quirico.

A las 18:00 hrs salida a la Ciudad de México.', 'Tour en Ciudad / Ecoturismo', 'Básico', NULL, NULL, '08:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'minas-de-tiza-y-valquirico', 0, 'Privado', 'Salidas 2025: programadas en servicio privado | No incluye Admisión a minas de Tiza, tiene un costo de $20 | Fuente: Catálogo Mex-Inca 2025, página 75.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Minas de Tiza') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Val''Quirico') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), id, 3 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), id, 4 FROM excursion_activity_types WHERE name='Aventura';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), 'Transportación redonda desde la CDMX');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), 'Visita al Rancho de Lavanda');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), 'Visita Val Quirico');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), 'Impuestos');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), 'Coordinador de grupo');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='minas-de-tiza-y-valquirico'), 'Admisión a Minas de Tiza', 20, 20, 0, NULL);

-- Página 76: Val'Quirico Navideño y Minas de Tiza
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='tlaxcala'), 'Val''Quirico Navideño y Minas de Tiza', 'Cita a las 09:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 10:00 hrs. esquina con Liverpool para salir hacía el estado de Tlaxcala en donde se visitarán las Minas de Tiza.

A la llegada descenderemos por un sendero hacía las minas de tiza, donde se podrá admirar formaciones rocosas impresionantes y sumergirse en la historia de la extracción de este mineral versátil, se tendrá tiempo para visitar la mina donde se podrán tomar fotos, videos, disfrutando de los maravillosos escenarios que ofrece.

Continuación a Val Quirico construido en los vestigios de la hacienda Santa Águeda, en el estado de Tlaxcala. Tiene el aspecto de un pueblo de arquitectura medieval con influencias de las regiones de la Toscana y Umbría (Italia) y de Segovia (España).

Aquí se tendrá la tarde libre para apreciar el decorado de Val ''Quirico

A las 18:00hrs aproximadamente Encendido del árbol y encendido de luces

A las 19:30hrs salida a la Ciudad de México.', 'Tour en Ciudad / Ecoturismo', NULL, NULL, NULL, '10:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'valquirico-navideno-y-minas-de-tiza', 0, 'Privado', 'Salidas 2025: Programadas en servicio privado | No incluye Admisión a minas de Tiza, tiene un costo de $20 | Fuente: Catálogo Mex-Inca 2025, página 76.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Minas de Tiza') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), d.id, 2 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='tlaxcala' AND lower(d.name)=lower('Val''Quirico') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), id, 1 FROM excursion_activity_types WHERE name='Caminata guiada';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), id, 2 FROM excursion_activity_types WHERE name='Historia local';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), id, 3 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), id, 4 FROM excursion_activity_types WHERE name='Aventura';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), 'Visita a Rancho de Lavanda');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), 'Visita a Val'' Quirico');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='valquirico-navideno-y-minas-de-tiza'), 'Admisión a Minas de Tiza', 20, 20, 0, NULL);

-- Página 77: Tuxpan - Tour de un día
INSERT INTO excursions (state_id, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, status, notes) VALUES ((SELECT id FROM states WHERE key='veracruz'), 'Tuxpan - Tour de un día', 'Cita a las 06:40 hrs. en Florencia No.70 esquina con Liverpool, para salir a las 07:00 hrs. hacia Tuxpan, Veracruz.

Llegada a aproximada a las 10:30 hrs. al restaurant Mar de Plata, a la orilla del mar, desayuno que incluye café, jugo o fruta, huevos al gusto, pan o tortillas.

Tiempo libre para disfrutar de la playa.

A las 14:00 hrs. tendremos la comida a base de Filete de pescado acompañado con guarnición de arroz y ensalada. Bebidas no incluidas, estas se pagan directamente en el restaurante.

A las 17:00 hrs. regreso a la Ciudad de México.

Llegada aproximada 21:00 hrs.

Fin de los servicios', 'Actividades acuáticas', 'Básico', 1299, 1249, '07:00', 'Florencia No.70 esquina con Liverpool', NULL, NULL, NULL, NULL, 'tuxpan-tour-de-un-dia', 0, 'Activo', 'Salidas 2025: Feb 8; Mar 22; Abr 26, 27; May 10; Jun 14; Oct 25; Nov 30 | Fuente: Catálogo Mex-Inca 2025, página 77.') ON CONFLICT(slug) DO UPDATE SET state_id=excluded.state_id, name=excluded.name, description=excluded.description, tour_type=excluded.tour_type, difficulty=excluded.difficulty, adult_price=excluded.adult_price, child_price=excluded.child_price, departure_time=excluded.departure_time, meeting_point=excluded.meeting_point, duration_hours=excluded.duration_hours, min_people=excluded.min_people, max_people=excluded.max_people, image=excluded.image, featured=excluded.featured, status=excluded.status, notes=excluded.notes, updated_at=CURRENT_TIMESTAMP;
DELETE FROM excursion_destinations WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia');
DELETE FROM excursion_activities WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia');
DELETE FROM includes_items WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia');
DELETE FROM extra_costs WHERE excursion_id=(SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia');
INSERT INTO excursion_destinations (excursion_id, destination_id, visit_order) SELECT (SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia'), d.id, 1 FROM destinations d JOIN states s ON s.id=d.state_id WHERE s.key='veracruz' AND lower(d.name)=lower('Tuxpan') ORDER BY d.id LIMIT 1;
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia'), id, 1 FROM excursion_activity_types WHERE name='Actividad acuatica';
INSERT INTO excursion_activities (excursion_id, activity_id, activity_order) SELECT (SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia'), id, 2 FROM excursion_activity_types WHERE name='Naturaleza';
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia'), 'Transportación');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia'), 'Desayuno');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia'), 'Comida a base de Filete de Pescado');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia'), 'Seguro de viajero');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia'), 'Coordinador de grupo');
INSERT INTO includes_items (excursion_id, item) VALUES ((SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia'), 'Impuestos');
INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes) VALUES ((SELECT id FROM excursions WHERE slug='tuxpan-tour-de-un-dia'), 'Bebidas en el restaurante', NULL, NULL, 0, 'Se pagan directamente en el restaurante.');

COMMIT;

-- Verificación sugerida:
-- SELECT COUNT(*) FROM excursions WHERE notes LIKE '%Catálogo Mex-Inca 2025%'; -- debe devolver 70
-- PRAGMA foreign_key_check;