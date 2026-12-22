// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_AdventCalendar_LevelsVData : public CCitadel_Modifier_BaseEventProcVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_LevelUpParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strLevelUpSound;
	CSoundEventName m_strCompletedSound;
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_LevelUpNotificationModifier;
	CEmbeddedSubclass< CCitadelModifier > m_CompletedNotificationModifier;
};
