USE CoralReefMonitoringDB

CREATE TABLE Countries (
	CountryID int PRIMARY KEY,
	CountryName varchar(255) NOT NULL
);

CREATE TABLE Sites (
	SiteID int PRIMARY KEY,
	SiteName varchar(255) NOT NULL,
	CountryID int NOT NULL,
	CoordinatesNS decimal(6,3)
		CHECK (CoordinatesNS BETWEEN -90 AND 90),
		-- latitude
	CoordinatesWE decimal(6,3)
		CHECK (CoordinatesWE BETWEEN -180 AND 180),
		-- longitude
	FOREIGN KEY (CountryID) REFERENCES Countries(CountryID)
);

-- different coral species
CREATE TABLE Species (
	SpeciesID int PRIMARY KEY,
	SpeciesName varchar(255) NOT NULL,
	CommonName varchar(255)
);

-- different organizations that conducted studies
CREATE TABLE ResearchOrgs (
	ResearchOrgID int PRIMARY KEY,
	ResearchOrgName varchar(255) NOT NULL
);

-- each study can have more than one observation - depends on the number of coral species examined
CREATE TABLE StudiesConditions (
	StudyID int PRIMARY KEY,
	SiteID int NOT NULL,
	StudyDate date NOT NULL,
	WaterTempCelsius decimal(5,2)
		CHECK (WaterTempCelsius > 0),
	WaterTempKelvin AS (WaterTempCelsius + 273.15),
	AirTempCelsius decimal(5,2)
		CHECK (AirTempCelsius > -273.15),
		-- the absolute zero temperatura
	AirTempKelvin AS (AirTempCelsius + 273.15),
	CurrentSpeedKts decimal(5,2)
		CHECK (CurrentSpeedKts >= 0),
	CurrentSpeedKmh AS (CurrentSpeedKts * 1.852),
	CurrentDirection varchar(2)
		CHECK (CurrentDirection IN('W', 'E', 'S', 'N', 'NW', 'NE', 'SE', 'SW')),
		-- direction of where the current is going - an example condition for it to be
		-- one of eight possible directions
	WindSpeedKts decimal(5,2)
		CHECK (WindSpeedKts >= 0),
	WindSpeedKmh AS (WindSpeedKts * 1.852),
	WindDirection varchar(2)
		CHECK (WindDirection IN('W', 'E', 'S', 'N', 'NW', 'NE', 'SE', 'SW')),
		-- direction of where the wind is coming from (different from the current's direction!)
	ResearchOrgID int NOT NULL
	FOREIGN KEY (ResearchOrgID) REFERENCES ResearchOrgs(ResearchOrgID),
	FOREIGN KEY (SiteID) REFERENCES Sites(SiteID)
);

-- one observation is the examination of one specific species in a given study at a given site
CREATE TABLE BleachingObservations (
	ObservationID int PRIMARY KEY,
	StudyID int NOT NULL,
	SpeciesID int NOT NULL,
	BleachingPercent int
		CHECK (BleachingPercent BETWEEN 0 AND 100),
	MortalityPercent int
		CHECK (MortalityPercent BETWEEN 0 AND 100),
	FOREIGN KEY (StudyID) REFERENCES StudiesConditions(StudyID),
	FOREIGN KEY (SpeciesID) REFERENCES Species(SpeciesID)
);