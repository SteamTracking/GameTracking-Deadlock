// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_CandyCaneHook_PullVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Gameplay"
	// MPropertyDescription = "Pull speed toward the latch point (units/sec)"
	float32 m_flPullSpeed; // = 2000
	// MPropertyDescription = "Stop pulling when the caster is this close to the latch point"
	float32 m_flArrivalDistance; // = 70
	// MPropertyDescription = "Radius around the caster that hits enemies during the pull. Each enemy is only hit once."
	float32 m_flHitRadius; // = 100
	// MPropertyDescription = "Stop pulling if the caster moves less than this far in m_flBlockedTime"
	float32 m_flBlockedDistance; // = 25
	// MPropertyDescription = "How long (seconds) the caster can be stuck before the pull is cancelled"
	float32 m_flBlockedTime; // = 0.25
	// MPropertyDescription = "Stop pulling if the latched enemy gets farther than this from the caster"
	float32 m_flBreakDistance; // = 2400
	float32 m_flMinReleaseTime; // = 0.15
	CEmbeddedSubclass< CCitadelModifier > m_ImmobilizeModifier;
};
