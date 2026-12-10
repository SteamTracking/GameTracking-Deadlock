// MPropertyAutoExpandSelf
class JuggleRaysThreshold_t
{
	// MPropertyDescription = "Juggle count that plays this particle."
	int32 m_nJuggles;
	// MPropertyDescription = "Attached to the ball's origin. Replaces whatever the previous threshold played."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_RaysParticle;
	// MPropertyDescription = "Value fed to the particle in CP3 for flashing."
	// MPropertyAttributeEditor = "VectorColor()"
	Vector m_vParticleColor; // = [ 1, 1, 1 ]
	// MPropertyDescription = "Material attributes set on the ball when this threshold is hit. They stay until the next threshold or the run ends."
	CUtlVector< JuggleBallRenderAttr_t > m_BallRenderAttributes;
	// MPropertyDescription = "Single float material attributes (roughness, scales, etc) set on the ball when this threshold is hit. They stay until the next threshold or the run ends."
	CUtlVector< JuggleBallRenderFloat_t > m_BallRenderFloats;
	// MPropertyDescription = "Model material group to switch the ball to when this threshold is hit (e.g. glass). Empty = leave the material as it is."
	CModelMaterialGroupName m_MaterialGroup;
};
