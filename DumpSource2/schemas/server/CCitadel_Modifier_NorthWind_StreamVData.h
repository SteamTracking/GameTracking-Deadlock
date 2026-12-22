// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_NorthWind_StreamVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Modifiers"
	// MPropertyDescription = "Put on all units in the stream, both teams. Slows moving against the wind, speeds up moving with it."
	CEmbeddedSubclass< CCitadelModifier > m_WindsweptModifier;
	// MPropertyStartGroup = "Gameplay"
	// MPropertyDescription = "How often (seconds) to check for units in the stream"
	float32 m_flUnitCheckInterval; // = 0.1
	// MPropertyDescription = "How long the wind effect lasts after a unit leaves the stream"
	float32 m_flWindLingerTime; // = 0.25
	int32 m_nBulletRedirectVolumeCount; // = 3
	float32 m_flBulletRedirectVolumeSpacing; // = 0.5
	// MPropertyStartGroup = "Visuals"
	// MPropertyDescription = "Plays while the stream is active. CP0 is starting point, pointing toward fire direction. CP1 is cone end. CP2.x is the radius at the tip, CP2.y is the radius at end."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_WindConeParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strWindConeClosestSound;
	CSoundEventName m_strWindConeOriginSound;
};
