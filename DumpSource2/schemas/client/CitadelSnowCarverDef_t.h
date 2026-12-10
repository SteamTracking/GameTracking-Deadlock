// MVDataRoot
class CitadelSnowCarverDef_t
{
	// MPropertyDescription = "Particle systems that use this carver"
	// MPropertyAutoExpandSelf
	CUtlVector< CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > > m_vecParticles;
	// MPropertyDescription = "Control point for the carve position"
	int32 m_nPositionControlPoint;
	// MPropertyDescription = "Control point with the radius in x. -1 = none, use Radius."
	int32 m_nRadiusControlPoint; // = 1
	// MPropertyDescription = "Scale on the control point radius. With no radius control point this is the radius in world units."
	float32 m_flRadius; // = 1
	// MPropertyDescription = "Stencil texture. White = top of the snow, black = pressed down by Depth. Uses materials/dev/snow/snow_impact if empty."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeCTextureBase > > m_Stencil;
	// MPropertyDescription = "Rotate the stencil by a random angle based on its position. If off the top of the stencil points along control point 0's forward."
	bool m_bRandomRotation; // = true
	// MPropertyDescription = "Carve depth for black in the stencil, 0-1 where 1 is down to the ground. Refill time is Depth x the trail lifetime."
	float32 m_flDepth; // = 1
	// MPropertyDescription = "Carve every frame while the effect is emitting (burrows, beams, ground waves). Otherwise carves once at the start."
	bool m_bFollow;
};
