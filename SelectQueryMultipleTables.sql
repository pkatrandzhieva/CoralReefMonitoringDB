SELECT
	sc.StudyID,
	sc.StudyDate,
	s.SiteName,
	ro.ResearchOrgName,
	bo.BleachingPercent
FROM StudiesConditions sc
JOIN Sites s
ON sc.SiteID = s.SiteID
JOIN ResearchOrgs ro
ON sc.ResearchOrgID = ro.ResearchOrgID
JOIN BleachingObservations bo
ON sc.StudyID = bo.StudyID;