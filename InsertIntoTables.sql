/*
Reference data - countries, coral species, and research organizations - is real,
though their associations and measurements are not. All other data is 
fictitious and illustrative, inspired by online sources, and should not be treated 
as actual observations.

Coral species were randomly chosen from https://aqualifeblog.com/types-of-coral-species/
and example research organizations from https://www.bco-dmo.org/dataset/773466.

Example current data and water temperatures are informed by https://map.current-lab.com; 
wind and air temperature data informed by Apple Weather; example site locations were
inspired by https://databayou.com/coral/reefs.html and https://www.google.com/maps;
bleaching and mortality percentages were fabricated.
*/

INSERT INTO Countries (CountryID, CountryName)
VALUES 
(1, 'Australia'),
(2, 'Brazil'),
(3, 'Costa Rica'),
(4, 'Guatemala'),
(5, 'India'),
(6, 'Iran'),
(7, 'Kiribati'),
(8, 'Malaysia'),
(9, 'Philippines'),
(10, 'Vietnam')

INSERT INTO Sites (SiteID, SiteName, CountryID, CoordinatesNS, CoordinatesWE)
VALUES
(1, 'Great Barrier Reef', 1, -19.586, 149.9),
(2, 'Ningaloo Reef', 1, -22.05, 113.90),
(3, 'Abrolhos Archipelago', 2, -17.962, -38.70),
(4, 'Fernando de Noronha', 2, -3.85, -32.434),
(5, 'Cocos Island', 3, 5.532, -87.06),
(6, 'Cahuita Reef', 3, 9.74, -82.841),
(7, 'Monterrico Reef', 4, 13.901, -90.48),
(8, 'Amatique Bay', 4, 15.8, -88.905),
(9, 'Gulf of Mannar', 5, 9, 79.00),
(10, 'Andaman Islands', 5, 11.60, 92.70),
(11, 'Kish', 6, 26.634, 53.95),
(12, 'Chabahar Coast', 6, 25.3, 60.599),
(13, 'Hengam Island', 6, 26.65, 55.889),
(14, 'Kiritimati Island', 7, 1.87, -157.36),
(15, 'Abaiang Atoll', 7, 1.80, 172.95),
(16, 'Sipadan Island', 8, 4.11, 118.63),
(17, 'Redang Island', 8, 5.78, 103.014),
(18, 'Sulu', 9, 8.262, 121.73),
(19, 'Tubbataha Reefs', 9, 8.83, 119.92),
(20, 'Apo Island', 9, 9.08, 123.27),
(21, 'Con Dao Islands', 10, 8.677, 106.608),
(22, 'Nha Trang Bay', 10, 12.201, 109.25)

INSERT INTO Species (SpeciesID, SpeciesName, CommonName)
VALUES
(1, 'Acropora cervicornis', 'Staghorn Coral'),
(2, 'Fungia fungites', 'Mushroom Coral'),
(3, 'Montastraea cavernosa', 'Great Star Coral'),
(4, 'Plerogyra sinuosa', 'Bubble Coral'),
(5, 'Heliopora coerulea', 'Blue Coral'),
(6, 'Dendrogyra cylindrus', 'Pillar Coral'),
(7, 'Millepora alcicornis', 'Fire Coral')

INSERT INTO ResearchOrgs(ResearchOrgID, ResearchOrgName)
VALUES
(1, 'Caribbean Coral Reef Institute'),
(2, 'Coral World Ocean and Reef Initiative'),
(3, 'Coral Restoration Foundation'),
(4, 'Reef Check Foundation'),
(5, 'The Ocean Research and Education Foundation')

INSERT INTO StudiesConditions (StudyID, SiteID, StudyDate, WaterTempCelsius, AirTempCelsius,
	CurrentSpeedKts, CurrentDirection, WindSpeedKts, WindDirection, ResearchOrgID)
VALUES
(1, 1, '2023-10-05', 25, 23, 1.25, 'SE', 9.7, 'E', 3),
(2, 1, '2024-01-17', 30.1, 30, 0.97, 'E', 8.1, 'NE', 5),
(3, 2, '2025-06-12', 26.4, 28, 1.15, 'SW', 7.2, 'S', 2),
(4, 2, '2024-02-19', 25.8, 31, 0.85, 'E', 9.1, 'NE', 4),
(5, 3, '2022-08-23', 26.1, 27, 1.35, 'NE', 6.8, 'E', 1),
(6, 4, '2026-03-14', 27.3, 29, 0.92, 'SE', 8.4, 'E', 3),
(7, 5, '2024-11-09', 28.2, 30, 1.42, 'W', 10.2, 'SW', 4),
(8, 5, '2025-05-21', 27.6, 32, 1.18, 'NW', 7.9, 'W', 2),
(9, 6, '2023-07-16', 28.5, 29, 0.76, 'E', 5.6, 'NE', 1),
(10, 7, '2025-04-08', 27.9, 31, 1.05, 'S', 8.3, 'SW', 5),
(11, 8, '2023-09-27', 28.1, 30, 1.22, 'SE', 6.9, 'E', 3),
(12, 8, '2026-01-11', 27.4, 28, 0.88, 'E', 9.5, 'NE', 2),
(13, 9, '2020-12-04', 27.8, 29, 1.31, 'NE', 7.4, 'E', 4),
(14, 10, '2025-06-18', 28.6, 31, 1.47, 'SW', 8.7, 'W', 1),
(15, 11, '2021-05-13', 25.3, 32, 0.68, 'NW', 6.2, 'N', 5),
(16, 11, '2022-02-25', 24.7, 29, 1.12, 'W', 9.3, 'NW', 2),
(17, 12, '2023-10-19', 27.1, 30, 1.25, 'SE', 7.8, 'S', 3),
(18, 13, '2024-07-07', 28.3, 33, 0.94, 'E', 5.9, 'NE', 4),
(19, 14, '2024-08-05', 28, 29, 1.38, 'E', 8.2, 'SE', 1),
(20, 14, '2025-03-22', 28.1, 30, 1.04, 'NE', 6.7, 'E', 5),
(21, 15, '2023-11-16', 29.1, 31, 0.83, 'W', 7.5, 'SW', 2),
(22, 16, '2024-04-29', 29.4, 30, 1.16, 'SE', 6.4, 'E', 3),
(23, 16, '2026-03-05', 26.1, 28, 1.25, 'SE', 8.4, 'E', 3),
(24, 17, '2022-06-30', 28.2, 29, 1.29, 'NE', 8.6, 'E', 4),
(25, 17, '2025-01-23', 27, 28, 0.91, 'N', 5.8, 'NE', 1),
(26, 18, '2021-09-14', 28.5, 30, 1.43, 'SW', 9.1, 'W', 5),
(27, 19, '2024-05-06', 29.2, 31, 1.08, 'SE', 7.3, 'S', 2),
(28, 20, '2023-12-21', 28.9, 30, 0.79, 'E', 6.1, 'NE', 3),
(29, 20, '2025-06-09', 29, 32, 1.34, 'SE', 8.8, 'S', 4),
(30, 21, '2020-07-25', 28.4, 30, 1.17, 'SW', 7.6, 'W', 1),
(31, 22, '2026-02-12', 26.8, 28, 0.96, 'NE', 6.5, 'E', 5)

INSERT INTO BleachingObservations (ObservationID, StudyID, SpeciesID,
	BleachingPercent, MortalityPercent)
VALUES
(1, 1, 3, 32, 5),
(2, 1, 5, 39, 3),
(3, 1, 3, 30, 13),
(4, 2, 2, 18, 3),
(5, 2, 6, 24, 5),
(6, 3, 1, 7, 1),
(7, 4, 3, 42, 8),
(8, 4, 5, 35, 6),
(9, 4, 7, 51, 12),
(10, 5, 2, 12, 2),
(11, 5, 4, 19, 4),
(12, 6, 6, 5, 0),
(13, 7, 1, 28, 5),
(14, 7, 3, 34, 7),
(15, 7, 5, 46, 9),
(16, 8, 2, 15, 2),
(17, 8, 7, 22, 4),
(18, 9, 4, 9, 1),
(19, 10, 1, 31, 6),
(20, 10, 6, 25, 4),
(21, 11, 2, 55, 14),
(22, 11, 4, 48, 11),
(23, 11, 7, 62, 18),
(24, 12, 3, 13, 2),
(25, 13, 1, 21, 3),
(26, 13, 5, 17, 2),
(27, 14, 2, 38, 7),
(28, 14, 4, 44, 9),
(29, 14, 6, 32, 5),
(30, 15, 7, 8, 1),
(31, 16, 1, 26, 4),
(32, 16, 3, 33, 6),
(33, 17, 2, 49, 10),
(34, 17, 5, 57, 15),
(35, 18, 7, 21, 8),
(36, 18, 4, 11, 1),
(37, 19, 1, 19, 3),
(38, 19, 6, 23, 4),
(39, 20, 2, 63, 19),
(40, 20, 3, 52, 13),
(41, 20, 5, 45, 10),
(42, 21, 7, 6, 0),
(43, 22, 1, 29, 5),
(44, 22, 4, 36, 7),
(45, 23, 2, 47, 9),
(46, 23, 5, 58, 16),
(47, 23, 6, 39, 8),
(48, 24, 3, 14, 2),
(49, 25, 1, 24, 4),
(50, 25, 7, 18, 3),
(51, 26, 2, 67, 21),
(52, 26, 4, 54, 14),
(53, 26, 6, 61, 17),
(54, 27, 5, 9, 1),
(55, 28, 1, 32, 6),
(56, 28, 3, 27, 5),
(57, 29, 2, 43, 9),
(58, 29, 4, 56, 13),
(59, 29, 7, 48, 11),
(60, 30, 6, 4, 0),
(61, 31, 1, 22, 3),
(62, 31, 3, 30, 5);