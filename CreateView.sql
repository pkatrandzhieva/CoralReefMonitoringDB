CREATE VIEW ReefOverview AS
SELECT
	sc.StudyID,
	sc.StudyDate,
	s.SiteName,
	sc.WaterTempCelsius,
	sc.CurrentSpeedKmh,
	ro.ResearchOrgName,
	bo.BleachingPercent
FROM StudiesConditions sc
JOIN Sites s
ON sc.SiteID = s.SiteID
JOIN ResearchOrgs ro
ON sc.ResearchOrgID = ro.ResearchOrgID
JOIN BleachingObservations bo
ON sc.StudyID = bo.StudyID;

-- comment the CREATE VIEW code and run the line below to see the view
--SELECT * FROM ReefOverview;