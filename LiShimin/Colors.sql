INSERT INTO PlayerColors(Type,Usage,PrimaryColor,SecondaryColor)
SELECT 'LEADER_LSM_TANG',Usage,PrimaryColor,SecondaryColor FROM PlayerColors WHERE Type='LEADER_QIN';
