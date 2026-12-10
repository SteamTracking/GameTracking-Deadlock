//=================================================================================================
// Reconstructed with Source 2 Viewer - https://valveresourceformat.github.io
//=================================================================================================
HEADER
{
	Description = "Seasonal Snow";
	DevShader = true;
	Version = 0;
	
	// Platform: VULKAN_SM_50
	// Programs: ps, vs
}

MODES
{
	Default();
}

FEATURES
{
	Feature( F_OVERLAY, 0..1, "Overlay" );
	Feature( F_GLINTS, 0..1, "Glints" );
}

COMMON
{
	#include "system.fxc"
}

struct VS_INPUT
{
	float3 vPositionSs : POSITION0  < Semantic( PosXyz ); >;                                      
};

VS
{
	
	[[layer_constant]] ExternalDescriptorSet g_globalLateBoundBindlessSet < Source(ExternalDescSet); Attribute("g_globalLateBoundBindlessSet"); >;
	[[layer_constant]] ExternalDescriptorSet g_lightBinnerGpuSet < Source(ExternalDescSet); Attribute("g_lightBinnerGpuSet"); >;
	
	// Source 2 Viewer - https://valveresourceformat.github.io
	// SPIR-V source, HLSL reflection with SPIRV-Cross by KhronosGroup
	
	static float4 gl_Position;
	static float3 vPositionSs;
	
	struct VS_INPUT
	{
	    float3 vPositionSs : POSITION0;
	};
	
	struct PS_INPUT
	{
	    float4 gl_Position : SV_Position;
	};
	
	void MainVs_inner()
	{
	    float4 _22489 = float4(vPositionSs, 1.0f);
	    _22489.y = -vPositionSs.y;
	    gl_Position = _22489;
	}
	
	PS_INPUT MainVs(VS_INPUT stage_input)
	{
	    vPositionSs = stage_input.vPositionSs;
	    MainVs_inner();
	    PS_INPUT stage_output;
	    stage_output.gl_Position = gl_Position;
	    return stage_output;
	}
	
	// ---------  SPIRV -> HLSL end  --------- 
	
	
	
	BoolAttribute(environmentmapped, true);
	BoolAttribute(environmentmappeddynamic, true);
	
}

PS
{
	StaticCombo( S_OVERLAY, F_OVERLAY );
	StaticCombo( S_GLINTS, F_GLINTS );
	StaticCombo( S_SHADER_QUALITY, 0..1 );
	
	float g_flPreMaskSlopeCos < UiType(Slider); Expression(cos(radians(min(g_flSlope+10,90)))); >;
	[[layer_constant]] ExternalDescriptorSet g_globalLateBoundBindlessSet < Source(ExternalDescSet); Attribute("g_globalLateBoundBindlessSet"); >;
	[[layer_constant]] ExternalDescriptorSet g_lightBinnerGpuSet < Source(ExternalDescSet); Attribute("g_lightBinnerGpuSet"); >;
	float4x4 g_mHighPrecisionWorldFromProj < Attribute("HighPrecisionWorldFromProj"); >;
	float4x4 g_mWorldToSnowOcclusion < Attribute("g_mWorldToSnowOcclusion"); >;
	Texture2D g_tColor < Channel(RGB, Box(TextureColor), Srgb); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tGBufferFlagsAndNormals < Attribute("g_tGBufferFlagsAndNormals"); SrgbRead(false); >;
	Texture2D g_tModulation < Channel(R, Box(TextureModulation), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tModulationNormal < Channel(RG, HemiOctIsoRoughness_RG_B(TextureModulationNormal), Linear); OutputFormat(ATI2N); SrgbRead(false); >;
	Texture2D g_tNormalRoughness < Channel(RGBA, HemiOctIsoRoughness_RG_B(TextureNormal, TextureRoughness), Linear); OutputFormat(BC7); SrgbRead(false); >;
	Texture2D g_tOverlayColor < Channel(RGB, ArtistDefined(TextureOverlayColor), Srgb); OutputFormat(DXT1); SrgbRead(true); >;
	Texture2D g_tOverlayNormalRoughness < Channel(RGBA, HemiOctIsoRoughness_RG_B(TextureOverlayNormal, TextureOverlayRoughness), Linear); OutputFormat(BC7); SrgbRead(false); >;
	Texture2D g_tSceneDepth < Attribute("SceneDepth"); SrgbRead(false); >;
	Texture2D g_tSlushColor < Channel(RGB, Box(TextureSlushColor), Srgb); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tSlushHeight < Channel(R, Box(TextureSlushHeight), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tSlushNormalRoughness < Channel(RGBA, HemiOctIsoRoughness_RG_B(TextureSlushNormal, TextureSlushRoughness), Linear); OutputFormat(BC7); SrgbRead(false); >;
	Texture2D g_tSnowOcclusionDepth < Attribute("SnowOcclusionDepth"); SrgbRead(false); >;
	Texture2D g_tSnowTrails < Attribute("SnowTrails"); SrgbRead(false); >;
	float2 g_vGlintConeCos < UiType(VectorText); Expression(float2(cos(radians(1.5*g_flGlintConeAngle)),cos(radians(.5*g_flGlintConeAngle)))); >;
	float3 g_vGlintToLightWs < UiType(VectorText); Expression(float3(cos(radians(g_vGlintLightAngles.x))*cos(radians(g_vGlintLightAngles.y)),cos(radians(g_vGlintLightAngles.x))*sin(radians(g_vGlintLightAngles.y)),sin(radians(g_vGlintLightAngles.x)))); >;
	float2 g_vNormalConeCos < UiType(VectorText); Expression(float2(min(cos(radians(g_flNormalConeAngle)),cos(radians(.75*g_flNormalConeAngle))-.0001),cos(radians(.75*g_flNormalConeAngle)))); >;
	float2 g_vOverlayRotationCosSin < UiType(VectorText); Expression(float2(cos(radians(g_flOverlayRotation)),sin(radians(g_flOverlayRotation)))); >;
	float4 g_vPixelToProj < Attribute("PixelToProj"); UiType(VectorText); >;
	float2 g_vSlopeCos < UiType(VectorText); Expression(float2(cos(radians(g_flSlope)),max(cos(radians(.6*g_flSlope)),cos(radians(g_flSlope))+.0001))); >;
	float3 g_vSnowOcclusionParams < Attribute("g_vSnowOcclusionParams"); UiType(VectorText); >;
	float4 g_vSnowTrailParams < Attribute("g_vSnowTrailParams"); UiType(VectorText); >;
	float4 g_vSnowTrailTimeParams < Attribute("g_vSnowTrailTimeParams"); UiType(VectorText); >;
	float4 g_vSnowTrailWindow < Attribute("g_vSnowTrailWindow"); UiType(VectorText); >;
	float2 g_vWallSin < UiType(VectorText); Expression(float2(sin(radians(.5*g_flWallAngle)),max(sin(radians(g_flWallAngle)),sin(radians(.5*g_flWallAngle))+.0001))); >;
	float2 g_vWallSlopeCos < UiType(VectorText); Expression(float2(cos(radians(g_flWallSlope)),max(cos(radians(g_flWallSlope*2/3)),cos(radians(g_flWallSlope))+.0001))); >;
	
	// Snow
	CreateInputTexture2D(TextureColor, Srgb, 8, "", "_color", "Snow,10 / Color,10 / 10", Default4(0.9, 0.9, 0.9, 0));
	CreateInputTexture2D(TextureNormal, Linear, 8, "NormalizeNormals", "_normal", "Snow,10 / Normal and Roughness,20 / 10", Default4(0.5, 0.5, 1, 0));
	float g_flMaxSnowDepth < Default(4); Range(0, 32); UiType(Slider); UiGroup("Snow,10 / Depth,30 / 10"); >;
	CreateInputTexture2D(TextureModulation, Linear, 8, "", "_mask", "Snow,10 / Depth,30 / 20", Default4(0.5, 0.5, 0.5, 0));
	CreateInputTexture2D(TextureRoughness, Linear, 8, "Inverse", "_rough", "Snow,10 / Normal and Roughness,20 / 20", Default4(0.6, 0.6, 0.6, 0));
	CreateInputTexture2D(TextureModulationNormal, Linear, 8, "NormalizeNormals", "_normal", "Snow,10 / Depth,30 / 22", Default4(0.5, 0.5, 1, 0));
	float g_flModulationNormalStrength < Default(1); Range(0, 4); UiType(Slider); UiGroup("Snow,10 / Depth,30 / 24"); >;
	float g_flModulationNormalFalloffStart < Default(0.75); UiType(Slider); UiGroup("Snow,10 / Depth,30 / 25"); >;
	float g_flModulationScale < Default(512); Range(1, 8192); UiType(Slider); UiGroup("Snow,10 / Depth,30 / 30"); >;
	float g_flTextureSize < Default(256); Range(1, 4096); UiType(Slider); UiGroup("Snow,10 / Normal and Roughness,20 / 30"); >;
	float g_flNormalConeAngle < Default(30); Range(0, 90); UiType(Slider); UiGroup("Snow,10 / Normal and Roughness,20 / 40"); >;
	float2 g_vModulationBrightnessContrast < Default2(0, 1); Range2(-1, 0, 1, 16); UiType(VectorText); UiGroup("Snow,10 / Depth,30 / 40"); >;
	float g_flEdgeNormalStrength < Default(2); Range(0, 16); UiType(Slider); UiGroup("Snow,10 / Depth,30 / 50"); >;
	
	// Overlay
	CreateInputTexture2D(TextureOverlayColor, Linear, 8, "", "_color", "Overlay,15 / Textures,10 / 10", Default4(0.5, 0.5, 0.5, 0));
	float g_flOverlayColorStrength < Default(1); UiType(Slider); UiGroup("Overlay,15 / Strength,20 / 10"); UiVisibility(F_OVERLAY); >;
	float g_flOverlayTextureSize < Default(512); Range(1, 4096); UiType(Slider); UiGroup("Overlay,15 / Transform,30 / 10"); UiVisibility(F_OVERLAY); >;
	CreateInputTexture2D(TextureOverlayNormal, Linear, 8, "NormalizeNormals", "_normal", "Overlay,15 / Textures,10 / 20", Default4(0.5, 0.5, 1, 0));
	float g_flOverlayNormalStrength < Default(1); UiType(Slider); UiGroup("Overlay,15 / Strength,20 / 20"); UiVisibility(F_OVERLAY); >;
	float g_flOverlayRotation < Range(0, 360); UiType(Slider); UiGroup("Overlay,15 / Transform,30 / 20"); UiVisibility(F_OVERLAY); >;
	CreateInputTexture2D(TextureOverlayRoughness, Linear, 8, "Inverse", "_rough", "Overlay,15 / Textures,10 / 30", Default4(0.5, 0.5, 0.5, 0));
	float g_flOverlayRoughnessStrength < UiType(Slider); UiGroup("Overlay,15 / Strength,20 / 30"); UiVisibility(F_OVERLAY); >;
	
	// Slush
	CreateInputTexture2D(TextureSlushColor, Srgb, 8, "", "_color", "Slush,20 / Color,10 / 10", Default4(0.35, 0.37, 0.4, 0));
	CreateInputTexture2D(TextureSlushHeight, Linear, 8, "", "_height", "Slush,20 / Blend,30 / 10", Default4(0.5, 0.5, 0.5, 0));
	CreateInputTexture2D(TextureSlushNormal, Linear, 8, "NormalizeNormals", "_normal", "Slush,20 / Normal and Roughness,20 / 10", Default4(0.5, 0.5, 1, 0));
	float g_flSlushDepth < Default(4); Range(0, 32); UiType(Slider); UiGroup("Slush,20 / Blend,30 / 10"); >;
	CreateInputTexture2D(TextureSlushRoughness, Linear, 8, "Inverse", "_rough", "Slush,20 / Normal and Roughness,20 / 20", Default4(0.15, 0.15, 0.15, 0));
	float g_flSlushRevealSoftness < Default(0.125); Range(0, 0.5); UiType(Slider); UiGroup("Slush,20 / Blend,30 / 20"); >;
	float g_flSlushTextureSize < Default(128); Range(1, 4096); UiType(Slider); UiGroup("Slush,20 / Normal and Roughness,20 / 30"); >;
	float2 g_vSlushBorderWidth < Default2(0.25, 0.1); UiType(VectorText); UiGroup("Slush,20 / Blend,30 / 30"); >;
	float2 g_vSlushBorderSoftness < Default2(0.5, 0.5); UiType(VectorText); UiGroup("Slush,20 / Blend,30 / 40"); >;
	
	// Glints
	float3 g_vGlintColor < Default3(1, 1, 1); UiType(Color); UiGroup("Glints,40 / Glints,10 / 10"); UiVisibility(F_GLINTS); >;
	float2 g_vGlintLightAngles < Default(45); Range2(0, -180, 90, 180); UiType(VectorText); UiGroup("Glints,40 / Light,20 / 10"); UiVisibility(F_GLINTS); >;
	float g_flGlintIntensity < Default(4); Range(0, 10); UiType(Slider); UiGroup("Glints,40 / Glints,10 / 20"); UiVisibility(F_GLINTS); >;
	float g_flGlintRadiusPixels < Default(3); Range(0.5, 10); UiType(Slider); UiGroup("Glints,40 / Glints,10 / 25"); UiVisibility(F_GLINTS); >;
	float g_flGlintDensity < Default(1); Range(0.05, 16); UiType(Slider); UiGroup("Glints,40 / Glints,10 / 30"); UiVisibility(F_GLINTS); >;
	float g_flGlintFlakeRoughness < Default(0.6); UiType(Slider); UiGroup("Glints,40 / Glints,10 / 40"); UiVisibility(F_GLINTS); >;
	float g_flGlintConeAngle < Default(2); Range(0.1, 20); UiType(Slider); UiGroup("Glints,40 / Glints,10 / 50"); UiVisibility(F_GLINTS); >;
	
	// Coverage
	float g_flMaxHeight < Default(1000); Range(0, 10000); UiType(Slider); UiGroup("Coverage,12 / Height,30 / 10"); >;
	float g_flSlope < Default(50); Range(0, 90); UiType(Slider); UiGroup("Coverage,12 / Slope,10 / 10"); >;
	float g_flWallAngle < Default(2); Range(0, 45); UiType(Slider); UiGroup("Coverage,12 / Walls,20 / 10"); >;
	float g_flWallSlope < Default(85); Range(0, 90); UiType(Slider); UiGroup("Coverage,12 / Walls,20 / 20"); >;
	float g_flNormalDetailBoost < Default(4); Range(1, 16); UiType(Slider); UiGroup("Coverage,12 / Walls,20 / 30"); >;
	
	
	// Variant parameters
	
	// SPIR-V reflection failed for backend HLSL:
	// cbuffer ID 5618 (name: _Globals_), member index 14 (name: g_vSlopeCos) cannot be expressed with either HLSL packing layout or packoffset.
	//
	// Re-attempting reflection with the GLSL backend.
	
	// Source 2 Viewer - https://valveresourceformat.github.io
	// SPIR-V source, GLSL reflection with SPIRV-Cross by KhronosGroup
	
	#version 460
	#extension GL_EXT_samplerless_texture_functions : require
	#if defined(GL_EXT_control_flow_attributes)
	#extension GL_EXT_control_flow_attributes : require
	#define SPIRV_CROSS_FLATTEN [[flatten]]
	#define SPIRV_CROSS_BRANCH [[dont_flatten]]
	#define SPIRV_CROSS_UNROLL [[unroll]]
	#define SPIRV_CROSS_LOOP [[dont_unroll]]
	#else
	#define SPIRV_CROSS_FLATTEN
	#define SPIRV_CROSS_BRANCH
	#define SPIRV_CROSS_UNROLL
	#define SPIRV_CROSS_LOOP
	#endif
	
	const ivec2 _705[8] = ivec2[](ivec2(1, 0), ivec2(-1, 0), ivec2(0, 1), ivec2(0, -1), ivec2(1), ivec2(-1, 1), ivec2(1, -1), ivec2(-1));
	const ivec2 _2009[2] = ivec2[](ivec2(4), ivec2(3));
	vec4 _3;
	
	struct _2508
	{
	    vec4 g_vPixelToProj;
	    mat4 g_mHighPrecisionWorldFromProj;
	    mat4 g_mWorldToSnowOcclusion;
	    vec3 g_vSnowOcclusionParams;
	    float g_flTextureSize;
	    vec2 g_vNormalConeCos;
	    float g_flMaxSnowDepth;
	    float g_flModulationNormalStrength;
	    float g_flModulationNormalFalloffStart;
	    float g_flModulationScale;
	    float g_flEdgeNormalStrength;
	    vec2 g_vModulationBrightnessContrast;
	    float g_flNormalDetailBoost;
	    float g_flMaxHeight;
	    vec2 g_vSlopeCos;
	    vec2 g_vWallSlopeCos;
	    vec2 g_vWallSin;
	    float g_flPreMaskSlopeCos;
	    float g_flSlushTextureSize;
	    float g_flSlushDepth;
	    float g_flSlushRevealSoftness;
	    vec2 g_vSlushBorderWidth;
	    vec2 g_vSlushBorderSoftness;
	    vec4 g_vSnowTrailParams;
	    vec4 g_vSnowTrailWindow;
	    vec4 g_vSnowTrailTimeParams;
	};
	
	layout(set = 1) uniform _2508 _Globals_;
	
	struct _1226
	{
	    vec2 _m0;
	    vec2 _m1;
	    float _m2;
	    vec3 _m3;
	    vec3 _m4;
	};
	
	layout(set = 1) uniform _1226 PerViewConstantBuffer_t;
	
	layout(set = 1, binding = 65) uniform texture2D g_tGBufferFlagsAndNormals;
	layout(set = 1, binding = 64) uniform texture2D g_tSceneDepth;
	layout(set = 1, binding = 54) uniform texture2D g_tSnowOcclusionDepth;
	layout(set = 1, binding = 27) uniform samplerShadow AddressU_Clamp_AddressV_Clamp_ComparisonFunc_GreaterEqual_Filter_ComparisonMinMagMipLinear;
	layout(set = 1, binding = 14) uniform sampler Filter_Anisotropic_MaxAniso_8;
	layout(set = 1, binding = 57) uniform texture2D g_tModulation;
	layout(set = 1, binding = 66) uniform texture2D g_tSnowTrails;
	layout(set = 1, binding = 28) uniform sampler AddressU_Wrap_AddressV_Wrap_Filter_MinMagMipPoint;
	layout(set = 1, binding = 63) uniform texture2D g_tSlushHeight;
	layout(set = 1, binding = 58) uniform texture2D g_tModulationNormal;
	layout(set = 1, binding = 56) uniform texture2D g_tNormalRoughness;
	layout(set = 1, binding = 55) uniform texture2D g_tColor;
	layout(set = 1, binding = 62) uniform texture2D g_tSlushNormalRoughness;
	layout(set = 1, binding = 61) uniform texture2D g_tSlushColor;
	
	layout(location = 0) out vec4 output_0;
	layout(location = 1) out vec4 output_1;
	layout(location = 2) out vec4 output_2;
	
	void main()
	{
	    ivec2 _17364 = ivec2(gl_FragCoord.xy);
	    ivec2 _11700 = ivec3(_17364, 0).xy;
	    vec4 _20457 = texelFetch(g_tGBufferFlagsAndNormals, _11700, 0);
	    if ((uint((_20457.w * 255.0) + 0.5) & 10u) == 0u)
	    {
	        discard;
	    }
	    vec4 _3300 = texelFetch(g_tSceneDepth, _11700, 0);
	    float _18947 = _3300.x;
	    if (_18947 <= 0.0)
	    {
	        discard;
	    }
	    vec4 _14015 = vec4((vec2(_17364) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	    vec3 _10521 = _14015.xyz / vec3(_14015.w);
	    vec4 _22905;
	    _22905.x = _10521.x;
	    _22905.y = _10521.y;
	    _22905.z = _10521.z;
	    vec3 _21834 = ((_22905.xyz / vec3(dot(PerViewConstantBuffer_t._m4, _22905.xyz))) * (PerViewConstantBuffer_t._m2 / _18947)) + PerViewConstantBuffer_t._m3;
	    if (_21834.z > _Globals_.g_flMaxHeight)
	    {
	        discard;
	    }
	    ivec2 _11064 = _17364 + ivec2(-1, 0);
	    vec4 _8944 = vec4((vec2(_11064) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	    vec3 _10522 = _8944.xyz / vec3(_8944.w);
	    vec4 _22906;
	    _22906.x = _10522.x;
	    _22906.y = _10522.y;
	    _22906.z = _10522.z;
	    vec3 _11914 = _21834 - (((_22906.xyz / vec3(dot(PerViewConstantBuffer_t._m4, _22906.xyz))) * (PerViewConstantBuffer_t._m2 / max(texelFetch(g_tSceneDepth, ivec3(_11064, 0).xy, 0).x, 1.0000000116860974230803549289703e-07))) + PerViewConstantBuffer_t._m3);
	    ivec2 _17953 = _17364 + ivec2(1, 0);
	    vec4 _8945 = vec4((vec2(_17953) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	    vec3 _10523 = _8945.xyz / vec3(_8945.w);
	    vec4 _22907;
	    _22907.x = _10523.x;
	    _22907.y = _10523.y;
	    _22907.z = _10523.z;
	    vec3 _11915 = (((_22907.xyz / vec3(dot(PerViewConstantBuffer_t._m4, _22907.xyz))) * (PerViewConstantBuffer_t._m2 / max(texelFetch(g_tSceneDepth, ivec3(_17953, 0).xy, 0).x, 1.0000000116860974230803549289703e-07))) + PerViewConstantBuffer_t._m3) - _21834;
	    ivec2 _17954 = _17364 + ivec2(0, -1);
	    vec4 _8946 = vec4((vec2(_17954) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	    vec3 _10524 = _8946.xyz / vec3(_8946.w);
	    vec4 _22908;
	    _22908.x = _10524.x;
	    _22908.y = _10524.y;
	    _22908.z = _10524.z;
	    vec3 _11916 = _21834 - (((_22908.xyz / vec3(dot(PerViewConstantBuffer_t._m4, _22908.xyz))) * (PerViewConstantBuffer_t._m2 / max(texelFetch(g_tSceneDepth, ivec3(_17954, 0).xy, 0).x, 1.0000000116860974230803549289703e-07))) + PerViewConstantBuffer_t._m3);
	    ivec2 _17955 = _17364 + ivec2(0, 1);
	    vec4 _8947 = vec4((vec2(_17955) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	    vec3 _10525 = _8947.xyz / vec3(_8947.w);
	    vec4 _22909;
	    _22909.x = _10525.x;
	    _22909.y = _10525.y;
	    _22909.z = _10525.z;
	    vec3 _9746 = (((_22909.xyz / vec3(dot(PerViewConstantBuffer_t._m4, _22909.xyz))) * (PerViewConstantBuffer_t._m2 / max(texelFetch(g_tSceneDepth, ivec3(_17955, 0).xy, 0).x, 1.0000000116860974230803549289703e-07))) + PerViewConstantBuffer_t._m3) - _21834;
	    bool _13658 = dot(_11914, _11914) < dot(_11915, _11915);
	    bool _6750 = dot(_11916, _11916) < dot(_9746, _9746);
	    vec3 _24243 = mix(_11915, _11914, bvec3(_13658));
	    vec3 _6434 = mix(_9746, _11916, bvec3(_6750));
	    vec3 _20013 = normalize(cross(_6434, _24243));
	    vec3 _20826;
	    if (dot(_20013, _21834 - PerViewConstantBuffer_t._m3) > 0.0)
	    {
	        _20826 = -_20013;
	    }
	    else
	    {
	        _20826 = _20013;
	    }
	    float _19828;
	    vec3 _19252 = normalize((_20457.xyz * 2.0) - vec3(1.0));
	    float _23035;
	    do
	    {
	        _19828 = _20826.z;
	        float _6636 = 1.0 - smoothstep(_Globals_.g_vWallSin.x, _Globals_.g_vWallSin.y, abs(_19828));
	        if (_6636 <= 0.0)
	        {
	            _23035 = 0.0;
	            break;
	        }
	        _23035 = _6636 * smoothstep(_Globals_.g_vWallSlopeCos.x, _Globals_.g_vWallSlopeCos.y, normalize(_19252 + ((_19252 - (_20826 * dot(_19252, _20826))) * (_Globals_.g_flNormalDetailBoost - 1.0))).z);
	        break;
	    } while(false);
	    bool _12885;
	    if (_23035 <= 0.0)
	    {
	        _12885 = max(_19828, _19252.z) <= _Globals_.g_flPreMaskSlopeCos;
	    }
	    else
	    {
	        _12885 = false;
	    }
	    if (_12885)
	    {
	        discard;
	    }
	    vec3 _13174;
	    vec3 _16073;
	    SPIRV_CROSS_BRANCH
	    if (_19828 < 0.996190011501312255859375)
	    {
	        ivec2 _19617 = ivec2(PerViewConstantBuffer_t._m0.xy);
	        ivec2 _15249 = (_19617 + ivec2(PerViewConstantBuffer_t._m1.xy)) - ivec2(1);
	        vec3 _13155;
	        _13155 = _19252;
	        int _8087;
	        vec3 _14382;
	        int _16208 = 0;
	        SPIRV_CROSS_UNROLL
	        for (;;)
	        {
	            bool _7956_ladder_break = false;
	            do
	            {
	                if (!(_16208 < 8))
	                {
	                    _7956_ladder_break = true;
	                    break;
	                }
	                ivec2 _11776 = _17364 + (_705[_16208] * _2009[_16208 >> 2]);
	                bool _12886;
	                if (any(lessThan(_11776, _19617)))
	                {
	                    _12886 = true;
	                }
	                else
	                {
	                    _12886 = any(greaterThan(_11776, _15249));
	                }
	                if (_12886)
	                {
	                    _14382 = _13155;
	                    break;
	                }
	                ivec2 _13528 = ivec3(_11776, 0).xy;
	                vec4 _8948 = vec4((vec2(_11776) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	                vec3 _10526 = _8948.xyz / vec3(_8948.w);
	                vec4 _22910;
	                _22910.x = _10526.x;
	                _22910.y = _10526.y;
	                _22910.z = _10526.z;
	                vec3 _9461 = (((_22910.xyz / vec3(dot(PerViewConstantBuffer_t._m4, _22910.xyz))) * (PerViewConstantBuffer_t._m2 / max(texelFetch(g_tSceneDepth, _13528, 0).x, 1.0000000116860974230803549289703e-07))) + PerViewConstantBuffer_t._m3) - _21834;
	                float _17874 = dot(_9461, _20826);
	                if ((_17874 * _17874) > (0.25 * dot(_9461, _9461)))
	                {
	                    _14382 = _13155;
	                    break;
	                }
	                vec3 _16111 = normalize((texelFetch(g_tGBufferFlagsAndNormals, _13528, 0).xyz * 2.0) - vec3(1.0));
	                if (dot(_16111, _20826) <= 0.0)
	                {
	                    _14382 = _13155;
	                    break;
	                }
	                _14382 = _13155 + _16111;
	                break;
	            } while(false);
	            if (_7956_ladder_break)
	            {
	                break;
	            }
	            _8087 = _16208 + 1;
	            _13155 = _14382;
	            _16208 = _8087;
	            continue;
	        }
	        vec3 _18756 = normalize(_13155);
	        float _5200 = smoothstep(_Globals_.g_vNormalConeCos.x, _Globals_.g_vNormalConeCos.y, dot(_18756, _20826)) * (1.0 - smoothstep(0.994520008563995361328125, 0.996190011501312255859375, _19828));
	        _13174 = (_19252 - _18756) * _5200;
	        _16073 = normalize(mix(_20826, _18756, vec3(_5200)));
	    }
	    else
	    {
	        _13174 = vec3(0.0);
	        _16073 = _20826;
	    }
	    float _20410;
	    float _7133;
	    vec2 _12053;
	    do
	    {
	        _20410 = _16073.z;
	        float _24297 = max(smoothstep(_Globals_.g_vSlopeCos.x, _Globals_.g_vSlopeCos.y, _20410), _23035);
	        SPIRV_CROSS_BRANCH
	        if (_24297 <= 0.0)
	        {
	            _12053 = vec2(0.0);
	            _7133 = 0.0;
	            break;
	        }
	        float _7479;
	        vec2 _12015;
	        do
	        {
	            vec4 _15003 = vec4(_21834 + (_16073 * (_Globals_.g_vSnowOcclusionParams.z * saturate(1.0 - _20410))), 1.0) * _Globals_.g_mWorldToSnowOcclusion;
	            float _12714 = _15003.z;
	            vec2 _18661 = vec3((_15003.xy * vec2(0.5, -0.5)) + vec2(0.5), _12714).xy;
	            if (any(notEqual(saturate(_18661), _18661)))
	            {
	                _12015 = vec2(0.0);
	                _7479 = 0.0;
	                break;
	            }
	            if (_12714 > 1.0)
	            {
	                _12015 = vec2(0.0);
	                _7479 = 1.0;
	                break;
	            }
	            if (_12714 < 0.0)
	            {
	                _12015 = vec2(0.0);
	                _7479 = 0.0;
	                break;
	            }
	            float _24417 = _12714 + _Globals_.g_vSnowOcclusionParams.x;
	            float _23711 = saturate((_20410 - 0.300000011920928955078125) * 3.3333332538604736328125);
	            vec2 _22513;
	            if (_23711 > 0.0)
	            {
	                vec3 _6901 = (vec4(vec3(1.0, 0.0, (-_16073.x) / _20410), 0.0) * _Globals_.g_mWorldToSnowOcclusion).xyz * vec3(0.5, -0.5, 1.0);
	                vec3 _25098 = (vec4(vec3(0.0, 1.0, (-_16073.y) / _20410), 0.0) * _Globals_.g_mWorldToSnowOcclusion).xyz * vec3(0.5, -0.5, 1.0);
	                float _13919 = _6901.x;
	                float _22892 = _25098.y;
	                float _15532 = _6901.y;
	                float _23842 = _25098.x;
	                float _15699 = _6901.z;
	                float _6498 = _25098.z;
	                _22513 = vec2((_15699 * _22892) - (_6498 * _15532), (_6498 * _13919) - (_15699 * _23842)) * (_23711 / ((_13919 * _22892) - (_15532 * _23842)));
	            }
	            else
	            {
	                _22513 = vec2(0.0);
	            }
	            float _13136;
	            float _16305;
	            float _17114;
	            vec2 _17133;
	            _13136 = 0.0;
	            _16305 = 0.0;
	            _17114 = 0.0;
	            _17133 = vec2(0.0);
	            int _21567;
	            float _13137;
	            vec2 _16306;
	            float _17115;
	            float _17134;
	            int _17017 = 0;
	            SPIRV_CROSS_UNROLL
	            for (;;)
	            {
	                if (!(_17017 < 3))
	                {
	                    break;
	                }
	                _13137 = _17114;
	                _16306 = _17133;
	                _17115 = _13136;
	                _17134 = _16305;
	                float _12199;
	                vec2 _14031;
	                int _14722;
	                float _20028;
	                float _22779;
	                int _17018 = 0;
	                SPIRV_CROSS_UNROLL
	                for (;;)
	                {
	                    if (!(_17018 < 3))
	                    {
	                        break;
	                    }
	                    float _7425 = float(_17018) - 1.0;
	                    float _6391 = float(_17017) - 1.0;
	                    float _23216 = (2.0 - abs(_7425)) * (2.0 - abs(_6391));
	                    vec2 _17531 = vec2(_7425, _6391) * _Globals_.g_vSnowOcclusionParams.y;
	                    float _13089 = textureLod(sampler2DShadow(g_tSnowOcclusionDepth, AddressU_Clamp_AddressV_Clamp_ComparisonFunc_GreaterEqual_Filter_ComparisonMinMagMipLinear), vec3((_18661 + _17531).xy, _24417 + dot(_22513, _17531)), 0.0) * _23216;
	                    _12199 = _17134 + _13089;
	                    _22779 = _17115 + _23216;
	                    _14031 = _16306 + (_17531 * _13089);
	                    float _21215 = _17531.x;
	                    _20028 = _13137 + ((_23216 * _21215) * _21215);
	                    _14722 = _17018 + 1;
	                    _13137 = _20028;
	                    _16306 = _14031;
	                    _17115 = _22779;
	                    _17134 = _12199;
	                    _17018 = _14722;
	                    continue;
	                }
	                _21567 = _17017 + 1;
	                _13136 = _17115;
	                _16305 = _17134;
	                _17114 = _13137;
	                _17133 = _16306;
	                _17017 = _21567;
	                continue;
	            }
	            vec2 _17642 = _17133 / vec2(_17114);
	            _12015 = vec2(dot(_17642, ((vec4(vec3(1.0, 0.0, 0.0), 0.0) * _Globals_.g_mWorldToSnowOcclusion).xyz * vec3(0.5, -0.5, 1.0)).xy), dot(_17642, ((vec4(vec3(0.0, 1.0, 0.0), 0.0) * _Globals_.g_mWorldToSnowOcclusion).xyz * vec3(0.5, -0.5, 1.0)).xy));
	            _7479 = _16305 / _13136;
	            break;
	        } while(false);
	        bool _12887;
	        if (_7479 > 0.0)
	        {
	            _12887 = _7479 < 1.0;
	        }
	        else
	        {
	            _12887 = false;
	        }
	        vec2 _10776;
	        if (_12887)
	        {
	            _10776 = _12015 * _24297;
	        }
	        else
	        {
	            _10776 = vec2(0.0);
	        }
	        _12053 = _10776;
	        _7133 = _24297 * saturate(_7479);
	        break;
	    } while(false);
	    if (_7133 <= 0.0)
	    {
	        discard;
	    }
	    float _23667 = 1.0 / max(_20410, 9.9999999747524270787835121154785e-07);
	    vec2 _9817 = _21834.xy;
	    vec2 _7366 = _9817 * vec2(1.0, -1.0);
	    vec2 _21480 = _24243.xy;
	    vec2 _10338 = (_21480 * vec2(1.0, -1.0)) * _23667;
	    vec2 _17591 = _6434.xy;
	    vec2 _11392 = (_17591 * vec2(1.0, -1.0)) * _23667;
	    float _12606 = 1.0 / _Globals_.g_flModulationScale;
	    vec2 _9874 = _7366 * _12606;
	    vec2 _25058 = _10338 * _12606;
	    vec2 _24839 = _11392 * _12606;
	    float _21452 = saturate((((textureGrad(sampler2D(g_tModulation, Filter_Anisotropic_MaxAniso_8), _9874, _25058, _24839).x - 0.5) * _Globals_.g_vModulationBrightnessContrast.y) + 0.5) + _Globals_.g_vModulationBrightnessContrast.x);
	    float _17508 = (_Globals_.g_flMaxSnowDepth * _7133) * _21452;
	    vec2 _8746;
	    float _24094;
	    do
	    {
	        vec2 _21856 = min(_9817 - _Globals_.g_vSnowTrailWindow.xy, _Globals_.g_vSnowTrailWindow.zw - _9817);
	        float _15325 = saturate(min(_21856.x, _21856.y) * _Globals_.g_vSnowTrailParams.y);
	        if (_15325 <= 0.0)
	        {
	            _8746 = vec2(0.0);
	            _24094 = _Globals_.g_vSnowTrailParams.w;
	            break;
	        }
	        vec2 _15829 = (_9817 * _Globals_.g_vSnowTrailParams.x) - vec2(0.5);
	        vec2 _10069 = fract(_15829);
	        vec2 _20745 = floor(_15829);
	        vec4 _18003 = vec4(_Globals_.g_vSnowTrailTimeParams.x);
	        vec4 _15122 = vec4(_Globals_.g_vSnowTrailParams.w);
	        vec4 _13843 = clamp(((_18003 - (textureGather(sampler2D(g_tSnowTrails, AddressU_Wrap_AddressV_Wrap_Filter_MinMagMipPoint), _20745 * _Globals_.g_vSnowTrailParams.z) * _Globals_.g_vSnowTrailTimeParams.z)) * _Globals_.g_vSnowTrailTimeParams.y) - _15122, vec4(0.0), _15122);
	        vec4 _18647 = clamp(((_18003 - (textureGather(sampler2D(g_tSnowTrails, AddressU_Wrap_AddressV_Wrap_Filter_MinMagMipPoint), (_20745 + vec2(2.0, 0.0)) * _Globals_.g_vSnowTrailParams.z) * _Globals_.g_vSnowTrailTimeParams.z)) * _Globals_.g_vSnowTrailTimeParams.y) - _15122, vec4(0.0), _15122);
	        vec4 _18648 = clamp(((_18003 - (textureGather(sampler2D(g_tSnowTrails, AddressU_Wrap_AddressV_Wrap_Filter_MinMagMipPoint), (_20745 + vec2(0.0, 2.0)) * _Globals_.g_vSnowTrailParams.z) * _Globals_.g_vSnowTrailTimeParams.z)) * _Globals_.g_vSnowTrailTimeParams.y) - _15122, vec4(0.0), _15122);
	        vec4 _6721 = clamp(((_18003 - (textureGather(sampler2D(g_tSnowTrails, AddressU_Wrap_AddressV_Wrap_Filter_MinMagMipPoint), (_20745 + vec2(2.0)) * _Globals_.g_vSnowTrailParams.z) * _Globals_.g_vSnowTrailTimeParams.z)) * _Globals_.g_vSnowTrailTimeParams.y) - _15122, vec4(0.0), _15122);
	        mat4 _19051 = mat4(vec4(_13843.wz, _18647.wz), vec4(_13843.xy, _18647.xy), vec4(_18648.wz, _6721.wz), vec4(_18648.xy, _6721.xy));
	        float _16898 = _10069.x;
	        float _10137 = _16898 * _16898;
	        float _19479 = _10137 * _16898;
	        float _19644 = 1.0 - _16898;
	        float _7181 = 3.0 * _10137;
	        float _12874 = _10069.y;
	        float _14941 = _12874 * _12874;
	        float _19480 = _14941 * _12874;
	        float _19645 = 1.0 - _12874;
	        float _7182 = 3.0 * _14941;
	        vec4 _15035 = vec4((_19645 * _19645) * _19645, ((3.0 * _19480) - (6.0 * _14941)) + 4.0, ((((-3.0) * _19480) + _7182) + (3.0 * _12874)) + 1.0, _19480) * 0.16666667163372039794921875;
	        vec4 _24592 = (vec4((_19644 * _19644) * _19644, ((3.0 * _19479) - (6.0 * _10137)) + 4.0, ((((-3.0) * _19479) + _7181) + (3.0 * _16898)) + 1.0, _19479) * 0.16666667163372039794921875) * _19051;
	        _8746 = vec2(dot((vec4((_16898 - 1.0) * _19644, _7181 - (4.0 * _16898), (((-3.0) * _10137) + (2.0 * _16898)) + 1.0, _10137) * 0.5) * _19051, _15035), dot(_24592, vec4((_12874 - 1.0) * _19645, _7182 - (4.0 * _12874), (((-3.0) * _14941) + (2.0 * _12874)) + 1.0, _14941) * 0.5)) * (_Globals_.g_vSnowTrailParams.x * _15325);
	        _24094 = mix(_Globals_.g_vSnowTrailParams.w, dot(_24592, _15035), _15325);
	        break;
	    } while(false);
	    float _17011 = min(_17508, _24094);
	    if (_17011 <= 0.0)
	    {
	        discard;
	    }
	    float _12607 = 1.0 / _Globals_.g_flSlushTextureSize;
	    vec2 _9875 = _7366 * _12607;
	    vec2 _25059 = _10338 * _12607;
	    vec2 _24840 = _11392 * _12607;
	    float _9649 = saturate(_17011 / max(_Globals_.g_flSlushDepth, 9.9999997473787516355514526367188e-05));
	    float _16937 = (saturate(clamp(1.0 - textureGrad(sampler2D(g_tSlushHeight, Filter_Anisotropic_MaxAniso_8), _9875, _25059, _24840).x, 9.9999997473787516355514526367188e-05, 0.99989998340606689453125)) * ((1.0 - _Globals_.g_flSlushRevealSoftness) - _Globals_.g_flSlushRevealSoftness)) + _Globals_.g_flSlushRevealSoftness;
	    float _21709;
	    do
	    {
	        if (_9649 == 1.0)
	        {
	            _21709 = 1.0;
	            break;
	        }
	        _21709 = smoothstep(-_Globals_.g_flSlushRevealSoftness, _Globals_.g_flSlushRevealSoftness, _9649 - _16937);
	        break;
	    } while(false);
	    float _7455;
	    float _11924;
	    float _13138;
	    if (_9649 < _16937)
	    {
	        _13138 = _Globals_.g_vSlushBorderSoftness.x;
	        _11924 = max(9.9999997473787516355514526367188e-05, _16937 - _Globals_.g_vSlushBorderWidth.x);
	        _7455 = max(9.9999997473787516355514526367188e-05, _16937 - (0.5 * _Globals_.g_vSlushBorderWidth.x));
	    }
	    else
	    {
	        _13138 = _Globals_.g_vSlushBorderSoftness.y;
	        _11924 = min(0.99989998340606689453125, _16937 + _Globals_.g_vSlushBorderWidth.y);
	        _7455 = min(0.99989998340606689453125, _16937 + (0.5 * _Globals_.g_vSlushBorderWidth.y));
	    }
	    float _6435 = smoothstep(mix(_7455, _11924, _13138), mix(_7455, _16937, _13138), _9649);
	    float _21055 = saturate(_21709 + (_6435 * (1.0 - _21709)));
	    float _7555 = (_21709 * (1.0 - _6435)) / max(_21055, 9.9999997473787516355514526367188e-05);
	    if (_21055 <= 0.0)
	    {
	        discard;
	    }
	    vec2 _9782 = _12053 * ((_Globals_.g_flEdgeNormalStrength * _Globals_.g_flMaxSnowDepth) * _21452);
	    float _13806 = float(_13658 ? (-1) : 1);
	    vec2 _13433 = _21480 * _13806;
	    float _16137 = float(_6750 ? (-1) : 1);
	    vec2 _6785 = _17591 * _16137;
	    vec3 _11324 = normalize(cross(_6434 + (vec3(0.0, 0.0, 1.0) * ((min(_17508 + dot(_9782, _6785), _24094 + dot(_8746, _6785)) - _17011) * _16137)), _24243 + (vec3(0.0, 0.0, 1.0) * ((min(_17508 + dot(_9782, _13433), _24094 + dot(_8746, _13433)) - _17011) * _13806))));
	    vec3 _11583;
	    if (dot(_11324, _20826) < 0.0)
	    {
	        _11583 = -_11324;
	    }
	    else
	    {
	        _11583 = _11324;
	    }
	    vec3 _9012 = _11583 + (_16073 - _20826);
	    float _9867 = ((_Globals_.g_flModulationNormalStrength * _7133) * (1.0 - smoothstep(_Globals_.g_flModulationNormalFalloffStart, 1.0, _21452))) * saturate(1.0 + ((_24094 - _17508) / (0.5 * _Globals_.g_flMaxSnowDepth)));
	    vec3 _19717;
	    SPIRV_CROSS_BRANCH
	    if (_9867 > 0.0)
	    {
	        vec4 _11179 = textureGrad(sampler2D(g_tModulationNormal, Filter_Anisotropic_MaxAniso_8), _9874, _25058, _24839);
	        float _15751 = _11179.x;
	        float _17298 = _11179.y;
	        float _16783 = (_15751 + _17298) - 1.00392162799835205078125;
	        float _11176 = _15751 - _17298;
	        _19717 = normalize(_9012 + (vec3(normalize(vec3(vec2(_16783, _11176), (1.0 - abs(_16783)) - abs(_11176))).xy, 0.0) * _9867));
	    }
	    else
	    {
	        _19717 = _9012;
	    }
	    vec3 _9485 = normalize(_19717 + (_13174 * (1.0 - smoothstep(0.125, 0.5, saturate(_17011 / _Globals_.g_flMaxSnowDepth)))));
	    float _12608 = 1.0 / _Globals_.g_flTextureSize;
	    vec2 _9876 = _7366 * _12608;
	    vec2 _25060 = _10338 * _12608;
	    vec2 _24841 = _11392 * _12608;
	    vec4 _11180 = textureGrad(sampler2D(g_tNormalRoughness, Filter_Anisotropic_MaxAniso_8), _9876, _25060, _24841);
	    float _15752 = _11180.x;
	    float _17299 = _11180.y;
	    float _16784 = (_15752 + _17299) - 1.00392162799835205078125;
	    float _11177 = _15752 - _17299;
	    vec3 _17934 = normalize(vec3(vec2(_16784, _11177), (1.0 - abs(_16784)) - abs(_11177)));
	    vec3 _12462 = textureGrad(sampler2D(g_tColor, Filter_Anisotropic_MaxAniso_8), _9876, _25060, _24841).xyz;
	    vec2 _11109 = _9485.xy;
	    float _14461 = _9485.z;
	    vec3 _11967 = normalize(vec3(_11109 + _17934.xy, abs(_17934.z) * _14461));
	    float _7291 = _11180.z;
	    vec3 _13139;
	    vec3 _13151;
	    float _24804;
	    SPIRV_CROSS_BRANCH
	    if (_7555 < 1.0)
	    {
	        vec4 _11182 = textureGrad(sampler2D(g_tSlushNormalRoughness, Filter_Anisotropic_MaxAniso_8), _9875, _25059, _24840);
	        float _15753 = _11182.x;
	        float _17300 = _11182.y;
	        float _16785 = (_15753 + _17300) - 1.00392162799835205078125;
	        float _11178 = _15753 - _17300;
	        vec3 _17935 = normalize(vec3(vec2(_16785, _11178), (1.0 - abs(_16785)) - abs(_11178)));
	        vec3 _17409 = vec3(_7555);
	        _13139 = mix(textureGrad(sampler2D(g_tSlushColor, Filter_Anisotropic_MaxAniso_8), _9875, _25059, _24840).xyz, _12462, _17409);
	        _13151 = normalize(mix(normalize(vec3(_11109 + _17935.xy, abs(_17935.z) * _14461)), _11967, _17409));
	        _24804 = mix(_11182.z, _7291, _7555);
	    }
	    else
	    {
	        _13139 = _12462;
	        _13151 = _11967;
	        _24804 = _7291;
	    }
	    output_0 = vec4((_13151.xyz * 0.5) + vec3(0.5), _21055);
	    output_1 = vec4(_13139, _21055);
	    output_2 = vec4(_24804, 0.0, 0.0, _21055);
	}
	
	
	// ---------  SPIRV -> HLSL end  --------- 
	
	
	
	BoolAttribute(environmentmapped, true);
	BoolAttribute(environmentmappeddynamic, true);
	TextureAttribute(RepresentativeTexture, g_tColor);
	
}
