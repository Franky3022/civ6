-- Register directly, even when another mod removes Qin from the roster.
INSERT INTO Players (
    Domain, CivilizationType, LeaderType, CivilizationName, CivilizationIcon,
    LeaderName, LeaderIcon, CivilizationAbilityName, CivilizationAbilityDescription,
    CivilizationAbilityIcon, LeaderAbilityName, LeaderAbilityDescription,
    LeaderAbilityIcon, Portrait, PortraitBackground
) VALUES (
    'Players:Expansion2_Players', 'CIVILIZATION_CHINA', 'LEADER_LSM_TANG',
    'LOC_CIVILIZATION_CHINA_NAME', 'ICON_CIVILIZATION_CHINA',
    'LOC_LSM_NAME', 'ICON_LEADER_LSM_TANG', 'LOC_TRAIT_CIVILIZATION_DYNASTIC_CYCLE_NAME',
    COALESCE((SELECT CivilizationAbilityDescription FROM Players
              WHERE Domain='Players:Expansion2_Players' AND LeaderType='LEADER_QIN'),
             'LOC_TRAIT_CIVILIZATION_DYNASTIC_CYCLE_EXPANSION2_DESCRIPTION'),
    'ICON_CIVILIZATION_CHINA', 'LOC_LSM_TRAIT', 'LOC_LSM_DESC',
    'ICON_LEADER_LSM_TANG', 'LSM_Tang_Portrait', 'LEADER_QIN_BACKGROUND'
);

INSERT INTO PlayerItems (Domain, CivilizationType, LeaderType, Type, Name, Description, Icon, SortIndex)
VALUES
('Players:Expansion2_Players','CIVILIZATION_CHINA','LEADER_LSM_TANG','UNIT_CHINESE_CROUCHING_TIGER','LOC_UNIT_CHINESE_CROUCHING_TIGER_NAME','LOC_UNIT_CHINESE_CROUCHING_TIGER_DESCRIPTION','ICON_UNIT_CHINESE_CROUCHING_TIGER',10),
('Players:Expansion2_Players','CIVILIZATION_CHINA','LEADER_LSM_TANG','IMPROVEMENT_GREAT_WALL','LOC_IMPROVEMENT_GREAT_WALL_NAME','LOC_IMPROVEMENT_GREAT_WALL_DESCRIPTION','ICON_IMPROVEMENT_GREAT_WALL',20),
('Players:Expansion2_Players','CIVILIZATION_CHINA','LEADER_LSM_TANG','UNIT_KNIGHT','LOC_LSM_X','LOC_LSM_XD','ICON_UNIT_LSM_XUANJIA',30);
