// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_IcicleRounds_ProcVData : public CCitadel_Modifier_BaseBulletPreRollProcVData
{
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_SlowModifier;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strHitConfirmSound;
};
