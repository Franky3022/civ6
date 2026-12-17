INSERT INTO Players(Domain,CivilizationType,LeaderType,CivilizationName,CivilizationIcon,LeaderName,LeaderIcon,CivilizationAbilityName,CivilizationAbilityDescription,CivilizationAbilityIcon,LeaderAbilityName,LeaderAbilityDescription,LeaderAbilityIcon,Portrait,Background)
SELECT Domain,CivilizationType,'LEADER_LSM_TANG',CivilizationName,CivilizationIcon,'LOC_LSM_NAME',LeaderIcon,CivilizationAbilityName,CivilizationAbilityDescription,CivilizationAbilityIcon,'LOC_LSM_TRAIT','LOC_LSM_DESC',LeaderAbilityIcon,Portrait,Background
FROM Players WHERE LeaderType='LEADER_QIN' AND Domain='Players:Expansion2_Players';
INSERT INTO PlayerItems(Domain,CivilizationType,LeaderType,Type,Name,Description,Icon,SortIndex)
SELECT Domain,CivilizationType,'LEADER_LSM_TANG',Type,Name,Description,Icon,SortIndex FROM PlayerItems WHERE LeaderType='LEADER_QIN' AND Domain='Players:Expansion2_Players';
INSERT INTO PlayerItems(Domain,CivilizationType,LeaderType,Type,Name,Description,Icon,SortIndex)
SELECT Domain,CivilizationType,LeaderType,'UNIT_KNIGHT','LOC_LSM_X','LOC_LSM_XD','ICON_UNIT_KNIGHT',30 FROM Players WHERE LeaderType='LEADER_LSM_TANG';
