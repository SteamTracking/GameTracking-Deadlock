//=================================================================================================
// Reconstructed with Source 2 Viewer - https://valveresourceformat.github.io
//=================================================================================================
HEADER
{
	Description = "Uber shader.";
	DevShader = false;
	Version = 15;
	
	// Platform: VULKAN_SM_60
	// Programs: ps, vs, rtx
}

MODES
{
	Depth(S_MODE_DEPTH);
	FrontDepth("depth_only_bindless.vfx");
	ShadowSilhouette("depth_only_bindless.vfx");
	Forward();
	Deferred();
	Outline(S_MODE_OUTLINE);
	Raytrace();
	ToolsWireframe(S_MODE_TOOLS_WIREFRAME);
	ToolsVis(S_MODE_TOOLS_VIS);
}

FEATURES
{
	Feature( F_MATERIAL_VARIANT, 0..1, "Material Referencing" );
	Feature( F_JITTER_VERTICES, 0..2 (0="No", 1="World Space", 2="Object Space"), "Vertex Animation" );
	Feature( F_ALPHA_TEST, 0..1, "Translucency" );
	Feature( F_TRANSLUCENT, 0..1, "Translucency" );
	Feature( F_ADDITIVE_BLEND, 0..1, "Translucency" );
	Feature( F_ADVANCED_TRANSLUCENCY, 0..1, "Translucency" );
	Feature( F_CLOAK, 0..1, "Translucency" );
	Feature( F_DETAIL, 0..1, "Detail Texture" );
	Feature( F_VERTEX_COLOR, 0..1, "Vertex Color" );
	Feature( F_PAINT_VERTEX_COLORS, 0..1, "Vertex Painting" );
	Feature( F_ENABLE_TEXTURE_TRANSFORMS, 0..1, "Texture Transforms" );
	Feature( F_SECONDARY_UV, 0..1, "Secondary UV" );
	Feature( F_RENDER_BACKFACES, 0..1, "Rendering" );
	Feature( F_USE_FRONT_FACE_NORMALS_FOR_BACK_FACES, 0..1, "Rendering" );
	Feature( F_DISABLE_DEPTH_WRITE, 0..1, "Rendering" );
	Feature( F_WRITE_DEPTH_BEFORE_ALPHA_BLENDING, 0..1, "Rendering" );
	Feature( F_OVERRIDE_BLOOM_AMOUNT, 0..1, "Rendering" );
	Feature( F_DISABLE_Z_PREPASS, 0..1, "Rendering" );
	Feature( F_DO_NOT_CAST_SHADOWS, 0..1, "Rendering" );
	Feature( F_SHEEN, 0..1, "PBR" );
	Feature( F_GLASS, 0..1, "PBR" );
	Feature( F_SELF_ILLUM, 0..1, "PBR" );
	Feature( F_UNLIT, 0..1, "NPR" );
	Feature( F_USE_NPR_LIGHTING, 0..1, "NPR" );
	Feature( F_NO_SPECULAR_AT_FULL_ROUGHNESS, 0..1, "NPR" );
	Feature( F_OVERRIDE_NPR_OUTLINE, 0..1, "NPR" );
	Feature( F_DISABLE_NPR_OUTLINE, 0..1, "NPR" );
	Feature( F_SOLID_COLOR_OUTLINE, 0..1, "NPR" );
	Feature( F_USE_STATUS_EFFECTS_PROXY, 0..1, "Enable Status Effects" );
	FeatureRule( Allow1( F_TRANSLUCENT, F_ALPHA_TEST ), "Translucent and Alpha Test are not compatible" );
	FeatureRule( Requires( F_ADDITIVE_BLEND, F_TRANSLUCENT ), "Additive blend requires Translucent" );
	FeatureRule( Requires( F_ADVANCED_TRANSLUCENCY, F_TRANSLUCENT, F_ALPHA_TEST ), "Advanced Translucency requires Translucent or Alpha Test" );
	FeatureRule( Allow1( F_VERTEX_COLOR, F_PAINT_VERTEX_COLORS ), "Vertex Color and Paint Vertex Colors are incompatible." );
	FeatureRule( Requires( F_WRITE_DEPTH_BEFORE_ALPHA_BLENDING, F_TRANSLUCENT ), "Write Depth Before Alpha Blending requires Translucent" );
	FeatureRule( Requires( F_NO_SPECULAR_AT_FULL_ROUGHNESS, F_USE_NPR_LIGHTING ), "No Specular At Full Roughness requires Use NPR Lighting (for now)" );
	FeatureRule( Requires( F_OVERRIDE_NPR_OUTLINE, F_USE_NPR_LIGHTING ), "Override NPR Outline requires Use NPR Lighting" );
	FeatureRule( Requires( F_DISABLE_NPR_OUTLINE, F_USE_NPR_LIGHTING ), "Disable NPR Outline requires NPR Lighting" );
	FeatureRule( Allow1( F_DISABLE_NPR_OUTLINE, F_OVERRIDE_NPR_OUTLINE ), "Disable NPR Outline and Override" );
	FeatureRule( Requires( F_SOLID_COLOR_OUTLINE, F_USE_NPR_LIGHTING ), "Solid Color Outline requires NPR Lighting" );
	FeatureRule( Allow1( F_SOLID_COLOR_OUTLINE, F_OVERRIDE_NPR_OUTLINE ), "Solid Color Outline and Disable Outline are incompatible" );
	FeatureRule( Requires( F_USE_STATUS_EFFECTS_PROXY, F_USE_NPR_LIGHTING, F_UNLIT, F_SELF_ILLUM ), "Effects Proxy requires NPR, Unlit, or Self-Illum" );
	FeatureRule( Allow1( F_OVERRIDE_BLOOM_AMOUNT, F_TRANSLUCENT ), "Override Bloom Amount and Translucent are not compatible" );
	FeatureRule( Allow1( F_SHEEN, F_GLASS, F_CLOAK, F_PAINT_VERTEX_COLORS ), "Aniso Gloss, Sheen, Clear Coat, Glass, Cloak, Cosmic Veil, and Paint Vertex Colors are not compatible" );
	FeatureRule( Allow1( F_SHEEN, F_GLASS, F_CLOAK, F_TRANSLUCENT ), "Aniso Gloss, Sheen, Clear Coat, Glass, Cloak, Cosmic Veil, and Translucent are not compatible" );
	FeatureRule( Allow1( F_SHEEN, F_GLASS, F_CLOAK, F_ADVANCED_TRANSLUCENCY ), "Aniso Gloss, Sheen, Clear Coat, Glass, Cloak, Cosmic Veil, and Advanced Translucency are not compatible" );
	FeatureRule( Allow1( F_SHEEN, F_GLASS, F_CLOAK, F_DETAIL ), "Aniso Gloss, Sheen, Clear Coat, Glass, Cloak, Cosmic Veil, and Detail are not compatible" );
	FeatureRule( Allow1( F_SHEEN, F_GLASS, F_CLOAK, F_UNLIT ), "Aniso Gloss, Sheen, Clear Coat, Glass, Cloak, Cosmic Veil, and Unlit are not compatible" );
	FeatureRule( Allow1( F_PAINT_VERTEX_COLORS, F_DETAIL ), "Paint vertex colors and Detail are not compatible" );
	FeatureRule( Requires( F_USE_FRONT_FACE_NORMALS_FOR_BACK_FACES, F_ALPHA_TEST ), "Use Front Face Normals requires Alpha Test" );
	FeatureRule( Requires( F_USE_FRONT_FACE_NORMALS_FOR_BACK_FACES, F_RENDER_BACKFACES ), "Use Front Face Normals requires Backfaces" );
	FeatureRule( Allow1( F_CLOAK, F_USE_STATUS_EFFECTS_PROXY ), "Cloak, Cosmic Veil, and Status Effects are not compatible" );
	FeatureRule( Allow1( F_UNLIT, F_DETAIL ), "Unlit and Detail are not compatible" );
	FeatureRule( Allow1( F_UNLIT, F_PAINT_VERTEX_COLORS ), "Unlit and Paint Vertex Colors are not compatible" );
	FeatureRule( Allow1( F_UNLIT, F_USE_NPR_LIGHTING ), "Unlit and NPR Lighting are not compatible" );
	FeatureRule( Allow1( F_UNLIT, F_SELF_ILLUM ), "Unlit and Self Illum are not compatible" );
}

COMMON
{
	#include "system.fxc"
}

struct VS_INPUT
{
	float4 vBlendIndices              : BLENDINDICES0  < Semantic( BlendIndices ); >;             
	float4 vVertexColor               : COLOR0         < Semantic( Color ); >;                     // S_VERTEX_COLOR=1
	float4 vVertexColor               : COLOR0         < Semantic( VertexPaintTintColor ); >;      // S_PAINT_VERTEX_COLORS=1
	float4 vPerVertexLighting         : COLOR1         < Semantic( PerVertexLighting ); >;         // D_BAKED_LIGHTING_FROM_VERTEX_STREAM=1
	uint4  nPackedFrame               : NORMAL0        < Semantic( CompressedTangentFrame ); >;   
	float2 vTexCoord2                 : TEXCOORD1      < Semantic( LowPrecisionUv1 ); >;           // S_SECONDARY_UV=1
	float4 vNormalOs                  : NORMAL0        < Semantic( Normal ); >;                   
	float3 vPositionOs                : POSITION0      < Semantic( PosXyz ); >;                    // D_CS_VERTEX_ANIMATION=0, D_BAKED_LIGHTING_FROM_LIGHTMAP=1, D_BAKED_LIGHTING_FROM_VERTEX_STREAM=1, S_JITTER_VERTICES=2
	float4 vTangentUOs_flTangentVSign : TANGENT0       < Semantic( TangentU_SignV ); >;           
	float2 vLightmapUV                : TEXCOORD3      < Semantic( LightmapUV ); >;                // D_BAKED_LIGHTING_FROM_LIGHTMAP=1
	float2 vTexCoord                  : TEXCOORD0      < Semantic( LowPrecisionUv ); >;           
	float2 nInstanceIdx               : TEXCOORD13     < Semantic( InstanceTransformUv ); >;      
};

VS
{
	StaticCombo( S_MODE_DEPTH, 0..1 );
	StaticCombo( S_MODE_OUTLINE, 0..1 );
	StaticCombo( S_MODE_TOOLS_WIREFRAME, 0..1 );
	StaticCombo( S_USE_NPR_LIGHTING, F_USE_NPR_LIGHTING );
	StaticCombo( S_USE_STATUS_EFFECTS_PROXY, F_USE_STATUS_EFFECTS_PROXY );
	StaticCombo( S_JITTER_VERTICES, F_JITTER_VERTICES );
	StaticCombo( S_PAINT_VERTEX_COLORS, F_PAINT_VERTEX_COLORS );
	StaticCombo( S_VERTEX_COLOR, F_VERTEX_COLOR );
	StaticCombo( S_SECONDARY_UV, F_SECONDARY_UV );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME ) );
	StaticComboRule( Requires( S_MODE_OUTLINE, S_USE_NPR_LIGHTING ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_USE_NPR_LIGHTING ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_USE_STATUS_EFFECTS_PROXY ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_PAINT_VERTEX_COLORS ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_VERTEX_COLOR ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_SECONDARY_UV ) );
	StaticComboRule( Allow1( S_MODE_OUTLINE, S_SECONDARY_UV ) );
	StaticComboRule( Allow1( S_VERTEX_COLOR, S_PAINT_VERTEX_COLORS ) );
	DynamicCombo( D_OUTPUT_MOTION_VECTORS, 0..1 );
	DynamicCombo( D_USE_STATUS_EFFECTS_PROXY, 0..1 );
	DynamicCombo( D_COMPRESSED_NORMALS_AND_TANGENTS, 0..1 );
	DynamicCombo( D_GLITCH, 0..1 );
	DynamicCombo( D_CS_VERTEX_ANIMATION, 0..1 );
	DynamicCombo( D_BAKED_LIGHTING_FROM_LIGHTMAP, 0..1 );
	DynamicCombo( D_BAKED_LIGHTING_FROM_VERTEX_STREAM, 0..1 );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, D_OUTPUT_MOTION_VECTORS ) );
	DynamicComboRule( Requires( D_USE_STATUS_EFFECTS_PROXY, S_USE_STATUS_EFFECTS_PROXY ) );
	DynamicComboRule( Requires( D_GLITCH, S_USE_STATUS_EFFECTS_PROXY ) );
	DynamicComboRule( Allow1( S_JITTER_VERTICES, D_GLITCH ) );
	DynamicComboRule( Allow1( D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_BAKED_LIGHTING_FROM_LIGHTMAP ) );
	DynamicComboRule( Allow1( S_MODE_DEPTH, D_COMPRESSED_NORMALS_AND_TANGENTS ) );
	DynamicComboRule( Allow1( S_MODE_DEPTH, S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_BAKED_LIGHTING_FROM_LIGHTMAP ) );
	DynamicComboRule( Allow1( S_USE_STATUS_EFFECTS_PROXY, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_BAKED_LIGHTING_FROM_LIGHTMAP ) );
	DynamicComboRule( Allow1( D_CS_VERTEX_ANIMATION, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_BAKED_LIGHTING_FROM_LIGHTMAP ) );
	
	ByteAddressBuffer g_animatedVertexCache < Attribute("AnimatedVertexCache"); >;
	bool g_bOverrideNprOutline < UiType(CheckBox); Expression(F_OVERRIDE_NPR_OUTLINE ? 1 : 0); >;
	bool g_bTexCoord2ScaleByModel < UiType(CheckBox); Expression(g_nScaleTexCoord2UByModelScaleAxis!=0 || g_nScaleTexCoord2VByModelScaleAxis!=0); >;
	bool g_bTexCoordScaleByModel < UiType(CheckBox); Expression(g_nScaleTexCoordUByModelScaleAxis!=0 || g_nScaleTexCoordVByModelScaleAxis!=0); >;
	float g_flGlitchDistortStrength < Default(0.4); Attribute("GlitchDistortStrength"); UiType(Slider); >;
	float g_flGlitchFrameRate < Default(15); Attribute("GlitchFrameRate"); UiType(Slider); >;
	float g_flGlitchJumpStrength < Default(1); Attribute("GlitchJumpStrength"); UiType(Slider); >;
	float g_flGlitchQuantizeScale < Default(0.25); Attribute("GlitchQuantizeScale"); UiType(Slider); >;
	float g_flGlitchQuantizeStrength < Default(0.95); Attribute("GlitchQuantizeStrength"); UiType(Slider); >;
	float g_flGlitchSpeed < Default(1); Attribute("GlitchSpeed"); UiType(Slider); >;
	float g_flGlitchStrength < Default(1); Attribute("GlitchStrength"); UiType(Slider); >;
	float g_flNPROutlineThickness < Attribute("g_flNPROutlineThickness"); UiType(Slider); >;
	[[layer_constant]] ExternalDescriptorSet g_globalLateBoundBindlessSet < Source(ExternalDescSet); Attribute("g_globalLateBoundBindlessSet"); >;
	[[layer_constant]] StructuredBuffer g_instanceBuffer < Attribute("InstanceBuffer"); >;
	[[layer_constant]] ExternalDescriptorSet g_lightBinnerGpuSet < Source(ExternalDescSet); Attribute("g_lightBinnerGpuSet"); >;
	int g_nGlitchQuantizeType < Default(2); Attribute("GlitchQuantizeType"); UiType(Slider); >;
	ByteAddressBuffer g_prevFrameAnimatedVertexCache < Attribute("PrevFrameAnimatedVertexCache"); >;
	[[layer_constant]] StructuredBuffer g_prevFrameTransformBuffer < Attribute("PrevFrameTransformBuffer"); >;
	Texture2D g_tJitterMask < Channel(R, None(TextureJitterMask1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tNprOutlineMask < Channel(R, Box(TextureNprOutlineMask1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	[[layer_constant]] StructuredBuffer g_transformBuffer < Attribute("TransformBuffer"); >;
	float2 g_vTexCoord2ScaleByModelOrigin < UiType(VectorText); Expression(float2(g_nScaleTexCoord2UByModelScaleOrigin/2,g_nScaleTexCoord2VByModelScaleOrigin/2)); >;
	float4 g_vTexCoord2ScaleByModelU < UiType(VectorText); Expression(float4((g_nScaleTexCoord2UByModelScaleAxis==1) ? 1 : 0,(g_nScaleTexCoord2UByModelScaleAxis==2) ? 1 : 0,(g_nScaleTexCoord2UByModelScaleAxis==3) ? 1 : 0,(g_nScaleTexCoord2UByModelScaleAxis==0) ? 1 : 0)); >;
	float4 g_vTexCoord2ScaleByModelV < UiType(VectorText); Expression(float4((g_nScaleTexCoord2VByModelScaleAxis==1) ? 1 : 0,(g_nScaleTexCoord2VByModelScaleAxis==2) ? 1 : 0,(g_nScaleTexCoord2VByModelScaleAxis==3) ? 1 : 0,(g_nScaleTexCoord2VByModelScaleAxis==0) ? 1 : 0)); >;
	float2 g_vTexCoordScaleByModelOrigin < UiType(VectorText); Expression(float2(g_nScaleTexCoordUByModelScaleOrigin/2,1-g_nScaleTexCoordVByModelScaleOrigin/2)); >;
	float4 g_vTexCoordScaleByModelU < UiType(VectorText); Expression(float4((g_nScaleTexCoordUByModelScaleAxis==1) ? 1 : 0,(g_nScaleTexCoordUByModelScaleAxis==2) ? 1 : 0,(g_nScaleTexCoordUByModelScaleAxis==3) ? 1 : 0,(g_nScaleTexCoordUByModelScaleAxis==0) ? 1 : 0)); >;
	float4 g_vTexCoordScaleByModelV < UiType(VectorText); Expression(float4((g_nScaleTexCoordVByModelScaleAxis==1) ? 1 : 0,(g_nScaleTexCoordVByModelScaleAxis==2) ? 1 : 0,(g_nScaleTexCoordVByModelScaleAxis==3) ? 1 : 0,(g_nScaleTexCoordVByModelScaleAxis==0) ? 1 : 0)); >;
	
	// Vertex Animation
	CreateInputTexture2D(TextureJitterMask1, Linear, 8, "", "_mask", "Vertex Animation,90", Default4(1, 0, 0, 0));
	bool g_bSynchronizeJitter1 < Default(1); UiType(CheckBox); UiGroup("Vertex Animation,90"); >;
	bool g_bUseSecondaryUvForJitterMask1 < UiType(CheckBox); UiGroup("Vertex Animation,90"); >;
	float g_flJitterQuantizeDisplacement1 < UiType(Slider); UiGroup("Vertex Animation,90"); >;
	float g_flJitterQuantizeTime1 < UiType(Slider); UiGroup("Vertex Animation,90"); >;
	float3 g_vJitterExpression1 < Range3(-1024, -1024, -1024, 1024, 1024, 1024); UiType(VectorText); UiGroup("Vertex Animation,90"); >;
	float g_flJitterSpeedA1 < Default(10); Range(0, 40); UiType(Slider); UiGroup("Vertex Animation,90 / Jitter Waves A,10"); >;
	float3 g_vJitterAmplitudesXA1 < Default(4); Range3(0, 0, 0, 64, 64, 64); UiType(VectorText); UiGroup("Vertex Animation,90 / Jitter Waves A,10"); >;
	float3 g_vJitterAmplitudesYA1 < Default2(0, 4); Range3(0, 0, 0, 64, 64, 64); UiType(VectorText); UiGroup("Vertex Animation,90 / Jitter Waves A,10"); >;
	float3 g_vJitterAmplitudesZA1 < Default3(0, 0, 4); Range3(0, 0, 0, 64, 64, 64); UiType(VectorText); UiGroup("Vertex Animation,90 / Jitter Waves A,10"); >;
	float3 g_vJitterFrequenciesA1 < Default3(0.02, 0.04, 0.08); Range3(-0.5, -0.5, -0.5, 0.5, 0.5, 0.5); UiType(VectorText); UiGroup("Vertex Animation,90 / Jitter Waves A,10"); >;
	float g_flJitterSpeedB1 < Default(7); Range(0, 40); UiType(Slider); UiGroup("Vertex Animation,90 / Jitter Waves B,20"); >;
	float3 g_vJitterAmplitudesXB1 < Range3(0, 0, 0, 64, 64, 64); UiType(VectorText); UiGroup("Vertex Animation,90 / Jitter Waves B,20"); >;
	float3 g_vJitterAmplitudesYB1 < Range3(0, 0, 0, 64, 64, 64); UiType(VectorText); UiGroup("Vertex Animation,90 / Jitter Waves B,20"); >;
	float3 g_vJitterAmplitudesZB1 < Range3(0, 0, 0, 64, 64, 64); UiType(VectorText); UiGroup("Vertex Animation,90 / Jitter Waves B,20"); >;
	float3 g_vJitterFrequenciesB1 < Default3(0.05, 0.09, 0.17); Range3(-0.5, -0.5, -0.5, 0.5, 0.5, 0.5); UiType(VectorText); UiGroup("Vertex Animation,90 / Jitter Waves B,20"); >;
	
	// NPR
	CreateInputTexture2D(TextureNprOutlineMask1, Linear, 8, "", "_mask", "NPR,100 / NPR Outline, 30", Default4(1, 0, 0, 0));
	float g_flOverrideNprOutlineThickness1 < Default(0.2); Range(0, 2); UiType(Slider); UiGroup("NPR,100 / NPR Outline, 30"); UiVisibility(F_OVERRIDE_NPR_OUTLINE && !F_DISABLE_NPR_OUTLINE); >;
	
	// Rendering
	bool g_bHideInMirrors1 < UiType(CheckBox); UiGroup("Rendering,200"); >;
	bool g_bMirrorOnly1 < UiType(CheckBox); UiGroup("Rendering,200"); >;
	
	// Texture Coordinates
	int g_nScaleTexCoordUByModelScaleAxis < Range4(0, 0, 0, 0, 3, 3, 3, 3); UiOptions("0=None,1=X,2=Y,3=Z"); UiType(Enum); UiGroup("Texture Coordinates/Scale/40"); >;
	int g_nScaleTexCoordVByModelScaleAxis < Range4(0, 0, 0, 0, 3, 3, 3, 3); UiOptions("0=None,1=X,2=Y,3=Z"); UiType(Enum); UiGroup("Texture Coordinates/Scale/50"); >;
	int g_nScaleTexCoordUByModelScaleOrigin < Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Left,1=Center,2=Right"); UiType(Enum); UiGroup("Texture Coordinates/Scale/55"); >;
	int g_nScaleTexCoordVByModelScaleOrigin < Default(2); Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Top,1=Center,2=Bottom"); UiType(Enum); UiGroup("Texture Coordinates/Scale/56"); >;
	int g_nScaleTexCoord2UByModelScaleAxis < Range4(0, 0, 0, 0, 3, 3, 3, 3); UiOptions("0=None,1=X,2=Y,3=Z"); UiType(Enum); UiGroup("Texture Coordinates/Scale/60"); >;
	int g_nScaleTexCoord2VByModelScaleAxis < Range4(0, 0, 0, 0, 3, 3, 3, 3); UiOptions("0=None,1=X,2=Y,3=Z"); UiType(Enum); UiGroup("Texture Coordinates/Scale/70"); >;
	int g_nScaleTexCoord2UByModelScaleOrigin < Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Left,1=Center,2=Right"); UiType(Enum); UiGroup("Texture Coordinates/Scale/75"); >;
	int g_nScaleTexCoord2VByModelScaleOrigin < Default(2); Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Top,1=Center,2=Bottom"); UiType(Enum); UiGroup("Texture Coordinates/Scale/76"); >;
	
	// SPIR-V reflection failed for backend HLSL:
	// cbuffer ID 5618 (name: _Globals_), member index 1 (name: g_vTexCoordScaleByModelU) cannot be expressed with either HLSL packing layout or packoffset.
	//
	// Re-attempting reflection with the GLSL backend.
	
	// Source 2 Viewer - https://valveresourceformat.github.io
	// SPIR-V source, GLSL reflection with SPIRV-Cross by KhronosGroup
	
	#version 460
	
	out float gl_ClipDistance[1];
	
	struct _1125
	{
	    uint _m0;
	    uint _m1;
	    uint _m2;
	    uint _m3;
	    uint _m4;
	    uint _m5;
	    uint _m6;
	    float _m7;
	};
	
	struct _1119
	{
	    mat3x4 _m0;
	};
	
	layout(set = 4, binding = 32, std430) readonly buffer g_instanceBuffer
	{
	    _1125 _m0[];
	} g_instanceBuffer_1;
	
	layout(set = 4, binding = 30, std430) readonly buffer g_transformBuffer
	{
	    _1119 _m0[];
	} g_transformBuffer_1;
	
	struct _1623
	{
	    int g_bTexCoordScaleByModel;
	    vec4 g_vTexCoordScaleByModelU;
	    vec4 g_vTexCoordScaleByModelV;
	    vec2 g_vTexCoordScaleByModelOrigin;
	    int g_bTexCoord2ScaleByModel;
	    vec4 g_vTexCoord2ScaleByModelU;
	    vec4 g_vTexCoord2ScaleByModelV;
	    vec2 g_vTexCoord2ScaleByModelOrigin;
	};
	
	layout(set = 0) uniform _1623 _Globals_;
	
	struct _1388
	{
	    mat4 _m0;
	    vec4 _m1;
	    vec4 _m2;
	    vec3 _m3;
	};
	
	layout(set = 0) uniform _1388 PerViewConstantBuffer_t;
	
	layout(location = 5) in uint nInstanceIdx;
	layout(location = 4) in uvec4 vBlendIndices;
	layout(location = 0) in vec3 vPositionOs;
	layout(location = 2) in vec3 vNormalOs;
	layout(location = 3) in vec4 vTangentUOs_flTangentVSign;
	layout(location = 1) in vec2 vTexCoord;
	layout(location = 0) out vec3 output_0;
	layout(location = 1) out vec4 output_1;
	layout(location = 2) out vec3 output_2;
	layout(location = 3) out vec4 output_3;
	layout(location = 4) out vec4 output_4;
	
	void main()
	{
	    uint _21785;
	    if (((g_instanceBuffer_1._m0[nInstanceIdx]._m5 >> uint(16)) & 15u) == 1u)
	    {
	        _21785 = g_instanceBuffer_1._m0[nInstanceIdx]._m1 + (2u + vBlendIndices.x);
	    }
	    else
	    {
	        _21785 = g_instanceBuffer_1._m0[nInstanceIdx]._m1;
	    }
	    mat4x3 _10676 = transpose(g_transformBuffer_1._m0[_21785]._m0);
	    vec3 _7726 = _10676[0];
	    vec3 _16758 = _10676[1];
	    vec3 _16759 = _10676[2];
	    mat3 _13976 = transpose(mat3(_7726 * (1.0 / dot(_7726, _7726)), _16758 * (1.0 / dot(_16758, _16758)), _16759 * (1.0 / dot(_16759, _16759))));
	    vec4 _23812 = vec4(uvec4(g_instanceBuffer_1._m0[nInstanceIdx]._m0 & 255u, (g_instanceBuffer_1._m0[nInstanceIdx]._m0 & 65280u) >> uint(8), (g_instanceBuffer_1._m0[nInstanceIdx]._m0 & 16711680u) >> uint(16), (g_instanceBuffer_1._m0[nInstanceIdx]._m0 & 4278190080u) >> uint(24))) * vec4(0.0039215688593685626983642578125);
	    vec3 _6253 = _23812.xyz;
	    vec3 _17828 = _6253 * vec3(0.077399380505084991455078125);
	    vec3 _7676 = pow((_6253 * vec3(0.947867333889007568359375)) + vec3(0.052132703363895416259765625), vec3(2.400000095367431640625));
	    float _21354;
	    if (_23812.x <= 0.040449999272823333740234375)
	    {
	        _21354 = _17828.x;
	    }
	    else
	    {
	        _21354 = _7676.x;
	    }
	    float _21355;
	    if (_23812.y <= 0.040449999272823333740234375)
	    {
	        _21355 = _17828.y;
	    }
	    else
	    {
	        _21355 = _7676.y;
	    }
	    float _19302;
	    if (_23812.z <= 0.040449999272823333740234375)
	    {
	        _19302 = _17828.z;
	    }
	    else
	    {
	        _19302 = _7676.z;
	    }
	    vec3 _23051 = vec4(vPositionOs.xyz, 1.0) * g_transformBuffer_1._m0[_21785]._m0;
	    vec4 _10829 = vTexCoord.xyxy;
	    bool _14874 = _Globals_.g_bTexCoordScaleByModel != 0;
	    bool _12885;
	    if (_14874)
	    {
	        _12885 = true;
	    }
	    else
	    {
	        _12885 = _Globals_.g_bTexCoord2ScaleByModel != 0;
	    }
	    vec4 _21710;
	    if (_12885)
	    {
	        bvec4 _9579 = greaterThanEqual(vTexCoord.xyxy, vec4(0.0));
	        float _25108 = length(vec3(g_transformBuffer_1._m0[_21785]._m0[0].x, g_transformBuffer_1._m0[_21785]._m0[1].x, g_transformBuffer_1._m0[_21785]._m0[2].x));
	        float _25109 = length(vec3(g_transformBuffer_1._m0[_21785]._m0[0].y, g_transformBuffer_1._m0[_21785]._m0[1].y, g_transformBuffer_1._m0[_21785]._m0[2].y));
	        float _18672 = length(vec3(g_transformBuffer_1._m0[_21785]._m0[0].z, g_transformBuffer_1._m0[_21785]._m0[1].z, g_transformBuffer_1._m0[_21785]._m0[2].z));
	        vec4 _21709;
	        if (_14874)
	        {
	            vec4 _10934 = vec4(_25108, _25109, _18672, 1.0);
	            vec4 _22475;
	            if (_9579.x)
	            {
	                vec4 _10180 = _10829;
	                _10180.x = ((vTexCoord.x - _Globals_.g_vTexCoordScaleByModelOrigin.x) * dot(_10934, _Globals_.g_vTexCoordScaleByModelU.xyzw)) + _Globals_.g_vTexCoordScaleByModelOrigin.x;
	                _22475 = _10180;
	            }
	            else
	            {
	                _22475 = _10829;
	            }
	            vec4 _12501;
	            if (_9579.y)
	            {
	                vec4 _10181 = _22475;
	                _10181.y = ((_22475.y - _Globals_.g_vTexCoordScaleByModelOrigin.y) * dot(_10934, _Globals_.g_vTexCoordScaleByModelV.xyzw)) + _Globals_.g_vTexCoordScaleByModelOrigin.y;
	                _12501 = _10181;
	            }
	            else
	            {
	                _12501 = _22475;
	            }
	            _21709 = _12501;
	        }
	        else
	        {
	            _21709 = _10829;
	        }
	        vec4 _12503;
	        if (_Globals_.g_bTexCoord2ScaleByModel != 0)
	        {
	            vec4 _10935 = vec4(_25108, _25109, _18672, 1.0);
	            vec4 _22476;
	            if (_9579.z)
	            {
	                vec4 _10182 = _21709;
	                _10182.z = ((_21709.z - _Globals_.g_vTexCoord2ScaleByModelOrigin.x) * dot(_10935, _Globals_.g_vTexCoord2ScaleByModelU.xyzw)) + _Globals_.g_vTexCoord2ScaleByModelOrigin.x;
	                _22476 = _10182;
	            }
	            else
	            {
	                _22476 = _21709;
	            }
	            vec4 _12502;
	            if (_9579.w)
	            {
	                vec4 _10183 = _22476;
	                _10183.w = ((_22476.w - _Globals_.g_vTexCoord2ScaleByModelOrigin.y) * dot(_10935, _Globals_.g_vTexCoord2ScaleByModelV.xyzw)) + _Globals_.g_vTexCoord2ScaleByModelOrigin.y;
	                _12502 = _10183;
	            }
	            else
	            {
	                _12502 = _22476;
	            }
	            _12503 = _12502;
	        }
	        else
	        {
	            _12503 = _21709;
	        }
	        _21710 = _12503;
	    }
	    else
	    {
	        _21710 = _10829;
	    }
	    vec4 _18256 = (vec4(_23051.xyz, 1.0) + (PerViewConstantBuffer_t._m2 * 1.0)).xyzw * PerViewConstantBuffer_t._m0;
	    output_0 = normalize(vNormalOs.xyz * _13976);
	    output_1 = _21710;
	    output_2 = _23051 - PerViewConstantBuffer_t._m3.xyz;
	    output_3 = vec4(_21354, _21355, _19302, _23812.w);
	    output_4 = vec4(normalize(vTangentUOs_flTangentVSign.xyz * _13976), vTangentUOs_flTangentVSign.w);
	    _18256.y = -_18256.y;
	    gl_Position = _18256;
	    gl_ClipDistance[0] = dot(vec4(_23051.xyz, 1.0), PerViewConstantBuffer_t._m1.xyzw);
	}
	
	
	// ---------  SPIRV -> HLSL end  --------- 
	
	
	
	BoolAttribute(BindlessResources, true);
	BoolAttribute(environmentmapped, true);
	BoolAttribute(environmentmappeddynamic, true);
	IntAttribute(TexCoordScaleByModelU, g_nScaleTexCoordUByModelScaleAxis-1);
	IntAttribute(TexCoordScaleByModelV, g_nScaleTexCoordVByModelScaleAxis-1);
	IntAttribute(TexCoordScaleByModelUOrigin, g_nScaleTexCoordUByModelScaleOrigin);
	IntAttribute(TexCoordScaleByModelVOrigin, g_nScaleTexCoordVByModelScaleOrigin);
	IntAttribute(TexCoord2ScaleByModelU, g_nScaleTexCoord2UByModelScaleAxis-1);
	IntAttribute(TexCoord2ScaleByModelV, g_nScaleTexCoord2VByModelScaleAxis-1);
	IntAttribute(TexCoord2ScaleByModelUOrigin, g_nScaleTexCoord2UByModelScaleOrigin);
	IntAttribute(TexCoord2ScaleByModelVOrigin, g_nScaleTexCoord2VByModelScaleOrigin);
	BoolAttribute(CanBatchWithDynamicShaderConstants, true);
	BoolAttribute(AllowBackfaceCulling, F_RENDER_BACKFACES ? 0 : 1);
	BoolAttribute(WriteDepthBeforeAlphaBlending, F_WRITE_DEPTH_BEFORE_ALPHA_BLENDING ? 1 : 0);
	BoolAttribute(PerVertexLighting, (F_USE_STATUS_EFFECTS_PROXY || F_UNLIT || F_USE_NPR_LIGHTING || F_CLOAK || F_ADVANCED_TRANSLUCENCY) ? 0 : 1);
	BoolAttribute(ForwardLayerOnly, F_USE_NPR_LIGHTING || F_USE_STATUS_EFFECTS_PROXY || F_UNLIT || F_SHEEN || F_CLOAK || F_GLASS || F_TRANSLUCENT);
	BoolAttribute(SupportsAggregateInstancing, (F_USE_STATUS_EFFECTS_PROXY || F_TRANSLUCENT || F_CLOAK) ? 0 : 1);
	BoolAttribute(UseShadowFastPath, (!F_JITTER_VERTICES && !F_ALPHA_TEST) ? 1 : 0);
	BoolAttribute(NprLitOutline, (F_USE_NPR_LIGHTING && !(F_DISABLE_NPR_OUTLINE || F_TRANSLUCENT || F_UNLIT || F_CLOAK || F_GLASS) && !F_SOLID_COLOR_OUTLINE) ? 1 : 0);
	BoolAttribute(NprSolidOutline, (F_USE_NPR_LIGHTING && !(F_DISABLE_NPR_OUTLINE || F_TRANSLUCENT || F_UNLIT || F_CLOAK || F_GLASS) && F_SOLID_COLOR_OUTLINE) ? 1 : 0);
	BoolAttribute(UseStatusEffectsProxy, F_USE_STATUS_EFFECTS_PROXY ? 1 : 0);
	BoolAttribute(HideInMirrors, g_bHideInMirrors1);
	BoolAttribute(MirrorOnly, g_bMirrorOnly1);
	
	#if (S_VERTEX_COLOR == 1)
		Float3Attribute(OcclusionCullingBoundsExpand, float3(dot3(abs(g_vJitterAmplitudesXA1),1.x),dot3(abs(g_vJitterAmplitudesYA1),1.x),dot3(abs(g_vJitterAmplitudesZA1),1.x)));
	#endif
	#if (S_PAINT_VERTEX_COLORS == 1)
		BoolAttribute(VertexPaintUIPickColor, true);
		BoolAttribute(VertexPaintUIPickColorAlpha, F_ALPHA_TEST || F_TRANSLUCENT);
	#endif
	#if (S_JITTER_VERTICES == 0)
		BoolAttribute(VertexPaintUIPickColor, true);
		BoolAttribute(VertexPaintUIPickColorAlpha, F_ALPHA_TEST || F_TRANSLUCENT);
	#endif
	#if (S_PAINT_VERTEX_COLORS == 0)
		Float3Attribute(OcclusionCullingBoundsExpand, float3(dot3(abs(g_vJitterAmplitudesXA1),1.x),dot3(abs(g_vJitterAmplitudesYA1),1.x),dot3(abs(g_vJitterAmplitudesZA1),1.x)));
	#endif
	#if (S_VERTEX_COLOR == 0)
		BoolAttribute(VertexPaintUIPickColor, true);
		BoolAttribute(VertexPaintUIPickColorAlpha, F_ALPHA_TEST || F_TRANSLUCENT);
	#endif
}

PS
{
	StaticCombo( S_MODE_DEPTH, 0..1 );
	StaticCombo( S_MODE_OUTLINE, 0..1 );
	StaticCombo( S_MODE_TOOLS_WIREFRAME, 0..1 );
	StaticCombo( S_USE_NPR_LIGHTING, F_USE_NPR_LIGHTING );
	StaticCombo( S_USE_STATUS_EFFECTS_PROXY, F_USE_STATUS_EFFECTS_PROXY );
	StaticCombo( S_ALPHA_TEST, F_ALPHA_TEST );
	StaticCombo( S_TRANSLUCENT, F_TRANSLUCENT );
	StaticCombo( S_SHEEN, F_SHEEN );
	StaticCombo( S_GLASS, F_GLASS );
	StaticCombo( S_ENABLE_TEXTURE_TRANSFORMS, F_ENABLE_TEXTURE_TRANSFORMS );
	StaticCombo( S_DETAIL, F_DETAIL );
	StaticCombo( S_MODE_TOOLS_VIS, 0..1 );
	StaticCombo( S_SHADER_QUALITY, 0..1 );
	StaticCombo( S_CLOAK, F_CLOAK );
	StaticCombo( S_UNLIT, F_UNLIT );
	StaticCombo( S_ADVANCED_TRANSLUCENCY, F_ADVANCED_TRANSLUCENCY );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME ) );
	StaticComboRule( Requires( S_MODE_OUTLINE, S_USE_NPR_LIGHTING ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_USE_NPR_LIGHTING ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_USE_STATUS_EFFECTS_PROXY ) );
	StaticComboRule( Allow1( S_MODE_OUTLINE, S_ENABLE_TEXTURE_TRANSFORMS ) );
	StaticComboRule( Allow1( S_MODE_OUTLINE, S_DETAIL ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_DETAIL ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_ENABLE_TEXTURE_TRANSFORMS ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_SHEEN ) );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, S_MODE_TOOLS_VIS ) );
	StaticComboRule( Requires( S_MODE_TOOLS_VIS, S_SHADER_QUALITY ) );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_MODE_OUTLINE, S_SHADER_QUALITY ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_ALPHA_TEST ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_MODE_OUTLINE, S_TRANSLUCENT ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_MODE_OUTLINE, S_UNLIT ) );
	StaticComboRule( Allow1( S_CLOAK, S_GLASS ) );
	StaticComboRule( Allow1( S_CLOAK, S_GLASS, S_MODE_TOOLS_WIREFRAME ) );
	StaticComboRule( Allow1( S_CLOAK, S_GLASS, S_MODE_OUTLINE ) );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_CLOAK, S_GLASS ) );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_TRANSLUCENT ) );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_DETAIL ) );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_SHEEN ) );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_GLASS ) );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_UNLIT ) );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_USE_NPR_LIGHTING ) );
	StaticComboRule( Allow1( S_TRANSLUCENT, S_ALPHA_TEST ) );
	StaticComboRule( Requires( S_ADVANCED_TRANSLUCENCY, S_TRANSLUCENT, S_ALPHA_TEST ) );
	StaticComboRule( Allow1( S_SHEEN, S_GLASS, S_CLOAK ) );
	StaticComboRule( Allow1( S_SHEEN, S_GLASS, S_CLOAK, S_TRANSLUCENT ) );
	StaticComboRule( Allow1( S_SHEEN, S_GLASS, S_CLOAK, S_ADVANCED_TRANSLUCENCY ) );
	StaticComboRule( Allow1( S_SHEEN, S_GLASS, S_CLOAK, S_DETAIL ) );
	StaticComboRule( Allow1( S_SHEEN, S_GLASS, S_CLOAK, S_UNLIT ) );
	StaticComboRule( Allow1( S_CLOAK, S_USE_STATUS_EFFECTS_PROXY ) );
	StaticComboRule( Allow1( S_UNLIT, S_DETAIL ) );
	StaticComboRule( Allow1( S_UNLIT, S_USE_NPR_LIGHTING ) );
	DynamicCombo( D_OUTPUT_MOTION_VECTORS, 0..1 );
	DynamicCombo( D_USE_STATUS_EFFECTS_PROXY, 0..1 );
	DynamicCombo( D_SOLID_OUTLINE, 0..1 );
	DynamicCombo( D_CLIP_BEHIND_VEIL, 0..1 );
	DynamicCombo( D_ENABLE_CLOAK, 0..1 );
	DynamicCombo( D_OPAQUE_FADE, 0..1 );
	DynamicCombo( D_DISCARD_IN_FRONT_OF_REFRACTIVE, 0..1 );
	DynamicCombo( D_SATURATION_VOLUMES, 0..1 );
	DynamicCombo( D_GLITCH, 0..1 );
	DynamicCombo( D_BAKED_LIGHTING_FROM_LIGHTMAP, 0..1 );
	DynamicCombo( D_BAKED_LIGHTING_FROM_VERTEX_STREAM, 0..1 );
	DynamicCombo( D_DISTANCE_FIELD_OCCLUSION, 0, Sys( 0 ) );
	DynamicCombo( D_MBOIT_PASS, 0, Sys( 0 ) );
	DynamicCombo( D_SEE_THRU_WALLS, 0..2 );
	DynamicCombo( D_RENDER_FORWARD_NORMALS, 0..1 );
	DynamicCombo( D_AREA_LIGHTS, 0..1 );
	DynamicCombo( D_DECAL_SHADOW_GAMEPLAY_OPTIMIZATIONS, 0..1 );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, D_OUTPUT_MOTION_VECTORS ) );
	DynamicComboRule( Requires( D_USE_STATUS_EFFECTS_PROXY, S_USE_STATUS_EFFECTS_PROXY ) );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_MODE_TOOLS_VIS, D_OUTPUT_MOTION_VECTORS ) );
	DynamicComboRule( Requires( D_SOLID_OUTLINE, S_MODE_OUTLINE ) );
	DynamicComboRule( Requires( D_CLIP_BEHIND_VEIL, S_USE_STATUS_EFFECTS_PROXY ) );
	DynamicComboRule( Requires( D_ENABLE_CLOAK, S_USE_STATUS_EFFECTS_PROXY ) );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_MODE_TOOLS_VIS, D_ENABLE_CLOAK, D_OUTPUT_MOTION_VECTORS ) );
	DynamicComboRule( Allow1( S_UNLIT, D_ENABLE_CLOAK ) );
	DynamicComboRule( Allow1( S_ADVANCED_TRANSLUCENCY, D_ENABLE_CLOAK ) );
	DynamicComboRule( Allow1( S_CLOAK, S_GLASS, D_OUTPUT_MOTION_VECTORS ) );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, D_OPAQUE_FADE ) );
	DynamicComboRule( Allow1( S_TRANSLUCENT, S_CLOAK, S_GLASS, D_OPAQUE_FADE ) );
	DynamicComboRule( Allow1( D_ENABLE_CLOAK, D_OPAQUE_FADE ) );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, D_DISCARD_IN_FRONT_OF_REFRACTIVE ) );
	DynamicComboRule( Requires( D_DISCARD_IN_FRONT_OF_REFRACTIVE, S_CLOAK, S_GLASS, D_ENABLE_CLOAK ) );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_MODE_TOOLS_VIS, S_MODE_OUTLINE, D_SATURATION_VOLUMES ) );
	DynamicComboRule( Requires( D_SATURATION_VOLUMES, S_TRANSLUCENT, S_CLOAK, S_GLASS, S_UNLIT, S_SHEEN, S_USE_NPR_LIGHTING ) );
	DynamicComboRule( Requires( D_GLITCH, S_USE_STATUS_EFFECTS_PROXY ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, D_ENABLE_CLOAK, D_GLITCH ) );
	DynamicComboRule( Allow1( D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_BAKED_LIGHTING_FROM_LIGHTMAP ) );
	DynamicComboRule( Allow1( S_MODE_DEPTH, S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM ) );
	DynamicComboRule( Allow1( D_OUTPUT_MOTION_VECTORS, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM ) );
	DynamicComboRule( Allow1( S_USE_STATUS_EFFECTS_PROXY, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM ) );
	DynamicComboRule( Allow1( S_UNLIT, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM ) );
	DynamicComboRule( Allow1( S_USE_NPR_LIGHTING, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM ) );
	DynamicComboRule( Allow1( S_CLOAK, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM ) );
	DynamicComboRule( Allow1( S_GLASS, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM ) );
	DynamicComboRule( Allow1( S_ADVANCED_TRANSLUCENCY, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM ) );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, D_OUTPUT_MOTION_VECTORS, D_DISTANCE_FIELD_OCCLUSION ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, D_DISTANCE_FIELD_OCCLUSION ) );
	DynamicComboRule( Allow1( S_TRANSLUCENT, D_DISTANCE_FIELD_OCCLUSION ) );
	DynamicComboRule( Allow1( S_CLOAK, D_DISTANCE_FIELD_OCCLUSION ) );
	DynamicComboRule( Allow1( S_GLASS, D_DISTANCE_FIELD_OCCLUSION ) );
	DynamicComboRule( Allow1( S_UNLIT, D_DISTANCE_FIELD_OCCLUSION ) );
	DynamicComboRule( Allow1( D_ENABLE_CLOAK, D_DISTANCE_FIELD_OCCLUSION ) );
	DynamicComboRule( Allow1( S_USE_NPR_LIGHTING, D_DISTANCE_FIELD_OCCLUSION ) );
	DynamicComboRule( Allow1( S_USE_STATUS_EFFECTS_PROXY, D_DISTANCE_FIELD_OCCLUSION ) );
	DynamicComboRule( Requires( D_MBOIT_PASS, S_GLASS, S_TRANSLUCENT ) );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_MODE_TOOLS_VIS, D_OUTPUT_MOTION_VECTORS, D_SATURATION_VOLUMES, D_MBOIT_PASS ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, S_MODE_TOOLS_VIS, D_SATURATION_VOLUMES, D_MBOIT_PASS ) );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_MODE_TOOLS_VIS, D_OUTPUT_MOTION_VECTORS, D_SATURATION_VOLUMES, D_MBOIT_PASS, D_SEE_THRU_WALLS ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, S_MODE_TOOLS_VIS, D_SATURATION_VOLUMES, D_MBOIT_PASS, D_SEE_THRU_WALLS ) );
	DynamicComboRule( Allow1( S_USE_STATUS_EFFECTS_PROXY, D_SEE_THRU_WALLS ) );
	DynamicComboRule( Requires( D_SEE_THRU_WALLS, S_UNLIT, S_TRANSLUCENT ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, D_RENDER_FORWARD_NORMALS, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_MBOIT_PASS ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, D_RENDER_FORWARD_NORMALS, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_SATURATION_VOLUMES ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, D_RENDER_FORWARD_NORMALS, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_SEE_THRU_WALLS ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, D_RENDER_FORWARD_NORMALS, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_ENABLE_CLOAK ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, D_RENDER_FORWARD_NORMALS, D_BAKED_LIGHTING_FROM_LIGHTMAP, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_DISTANCE_FIELD_OCCLUSION ) );
	DynamicComboRule( Requires( D_MBOIT_PASS, D_DISCARD_IN_FRONT_OF_REFRACTIVE ) );
	DynamicComboRule( Requires( D_AREA_LIGHTS, S_GLASS ) );
	DynamicComboRule( Allow1( S_USE_NPR_LIGHTING, D_AREA_LIGHTS ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, S_MODE_DEPTH, D_AREA_LIGHTS ) );
	DynamicComboRule( Allow1( S_TRANSLUCENT, D_RENDER_FORWARD_NORMALS ) );
	DynamicComboRule( Allow1( S_GLASS, D_RENDER_FORWARD_NORMALS ) );
	DynamicComboRule( Requires( D_RENDER_FORWARD_NORMALS, S_UNLIT, S_CLOAK, S_SHEEN, S_USE_NPR_LIGHTING, S_USE_STATUS_EFFECTS_PROXY ) );
	DynamicComboRule( Requires( D_CLIP_BEHIND_VEIL, S_MODE_OUTLINE, D_RENDER_FORWARD_NORMALS ) );
	DynamicComboRule( Requires( D_OUTPUT_MOTION_VECTORS, D_RENDER_FORWARD_NORMALS, S_MODE_DEPTH, S_MODE_OUTLINE ) );
	DynamicComboRule( Allow1( S_UNLIT, D_DECAL_SHADOW_GAMEPLAY_OPTIMIZATIONS ) );
	DynamicComboRule( Allow1( S_MODE_DEPTH, D_DECAL_SHADOW_GAMEPLAY_OPTIMIZATIONS ) );
	DynamicComboRule( Allow1( S_MODE_OUTLINE, D_DECAL_SHADOW_GAMEPLAY_OPTIMIZATIONS ) );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, D_DECAL_SHADOW_GAMEPLAY_OPTIMIZATIONS ) );
	DynamicComboRule( Requires( D_DECAL_SHADOW_GAMEPLAY_OPTIMIZATIONS, S_USE_NPR_LIGHTING, S_UNLIT, S_USE_STATUS_EFFECTS_PROXY, S_SHEEN, S_CLOAK, D_ENABLE_CLOAK, S_GLASS, S_TRANSLUCENT ) );
	
	RenderState(BackStencilPassOp, Replace);
	RenderState(CullMode, F_RENDER_BACKFACES ? None : Back);
	RenderState(CullMode, (exists(ShaderVar_WireframeBackfaces) && ShaderVar_WireframeBackfaces) ? None : F_RENDER_BACKFACES ? None : Back);
	RenderState(DepthBiasClamp, 0);
	RenderState(DepthEnable, exists(ShaderVar_WireframeDepthEnable) ? ShaderVar_WireframeDepthEnable : true);
	RenderState(DepthFunc, GreaterEqual);
	RenderState(DepthFunc, Always);
	RenderState(DepthFunc, (F_DISABLE_DEPTH_WRITE || F_DISABLE_Z_PREPASS) ? GreaterEqual : Equal);
	RenderState(DepthWriteEnable, false);
	RenderState(DepthWriteEnable, F_DISABLE_DEPTH_WRITE ? false : true);
	RenderState(DepthWriteEnable, (F_DISABLE_DEPTH_WRITE && !F_DISABLE_Z_PREPASS) ? false : true);
	RenderState(FillMode, Wireframe);
	RenderState(SlopeScaleDepthBias, 0);
	RenderState(StencilEnable, true);
	RenderState(StencilPassOp, Replace);
	RenderState(StencilRef, 2);
	RenderState(StencilRef, 6);
	RenderState(StencilRef, 16);
	RenderState(StencilWriteMask, 2);
	RenderState(StencilWriteMask, 6);
	[[layer_constant]] StructuredBuffer g_BarnLights < Attribute("BarnLights"); >;
	[[layer_constant]] StructuredBuffer g_CullBits < Attribute("CullBits"); >;
	bool g_bNPRBounceDiffuse < Attribute("g_bNPRBounceDiffuse"); UiType(CheckBox); >;
	bool g_bNPRDirectDiffuse < Attribute("g_bNPRDirectDiffuse"); UiType(CheckBox); >;
	bool g_bNPRDirectSpecular < Attribute("g_bNPRDirectSpecular"); UiType(CheckBox); >;
	bool g_bNPRExposureControl < Attribute("g_bNPRExposureControl"); UiType(CheckBox); >;
	bool g_bNPRRimLighting < Attribute("g_bNPRRimLighting"); UiType(CheckBox); >;
	bool g_bNPRRimLightingDepthOcclusion < Attribute("g_bNPRRimLightingDepthOcclusion"); UiType(CheckBox); >;
	bool g_bNoSpecularAtFullRoughness < UiType(CheckBox); Expression(F_NO_SPECULAR_AT_FULL_ROUGHNESS ? 1 : 0); >;
	bool g_bOverrideBloomAmount < UiType(CheckBox); Expression(F_OVERRIDE_BLOOM_AMOUNT ? 1 : 0); >;
	bool g_bPaintVertexColors < UiType(CheckBox); Expression(F_PAINT_VERTEX_COLORS ? 1 : 0); >;
	bool g_bSelfIllum < UiType(CheckBox); Expression(F_SELF_ILLUM ? 1 : 0); >;
	bool g_bUseFrontFaceNormalsForBackFaces < UiType(CheckBox); Expression(F_USE_FRONT_FACE_NORMALS_FOR_BACK_FACES ? 1 : 0); >;
	bool g_bVertexColor < UiType(CheckBox); Expression(F_VERTEX_COLOR ? 1 : 0); >;
	float g_fNPRSpecularRoughnessBias < Attribute("g_fNPRSpecularRoughnessBias"); UiType(Slider); >;
	float g_fToolsVisMaxLightingComplexity < Default(8); Attribute("g_fToolsVisMaxLightingComplexity"); UiType(Slider); >;
	float2 g_flAlphaAngleScaleBias1 < UiType(VectorText); Expression((g_flAlphaAnglePower1<0) ? float2(-1,1) : float2(1,0)); >;
	float g_flCloakFactorFromCode < Default(1); Attribute("$cloakfactor"); UiType(Slider); >;
	float g_flFullyCloakedRefractFactorFromCode < Default(1); Attribute("$fullycloakedrefractfactor"); UiType(Slider); >;
	float g_flGlitchBreakupStrength < Default(0.2); Attribute("GlitchBreakupStrength"); UiType(Slider); >;
	float g_flGlitchFrameRate < Default(15); Attribute("GlitchFrameRate"); UiType(Slider); >;
	float g_flGlitchScanlineStrength < Default(0.5); Attribute("GlitchScanlineStrength"); UiType(Slider); >;
	float g_flGlitchSpeed < Default(1); Attribute("GlitchSpeed"); UiType(Slider); >;
	float g_flGlitchStrength < Default(1); Attribute("GlitchStrength"); UiType(Slider); >;
	float g_flGlitchWhiteNoiseStrength < Default(1); Attribute("GlitchWhiteNoiseStrength"); UiType(Slider); >;
	float g_flIsAdditive < UiType(Slider); Expression(F_ADDITIVE_BLEND ? 1 : 0); >;
	float g_flNPRDiffusePbrBlend < Attribute("g_flNPRDiffusePbrBlend"); UiType(Slider); >;
	float g_flNPRDiffuseStepSharpness < Attribute("g_flNPRDiffuseStepSharpness"); UiType(Slider); >;
	float g_flNPRDirectLightWrap < Attribute("g_flNPRDirectLightWrap"); UiType(Slider); >;
	float g_flNPRExposureControlPbrBlend < Attribute("g_flNPRExposureControlPbrBlend"); UiType(Slider); >;
	float g_flNPRRimLightFalloff < Attribute("g_flNPRRimLightFalloff"); UiType(Slider); >;
	float g_flNPRRimLightStrength < Attribute("g_flNPRRimLightStrength"); UiType(Slider); >;
	float g_flNPRRimLightWrap < Attribute("g_flNPRRimLightWrap"); UiType(Slider); >;
	float g_flNPRRimOcclusionSampleDistance < Attribute("g_flNPRRimOcclusionSampleDistance"); UiType(Slider); >;
	float g_flNPRSpecularReflectance < Attribute("g_flNPRSpecularReflectance"); UiType(Slider); >;
	float g_flNPRSpecularStepSharpness < Attribute("g_flNPRSpecularStepSharpness"); UiType(Slider); >;
	float g_flNPRSpecularTint < Attribute("g_flNPRSpecularTint"); UiType(Slider); >;
	float g_flOoNPRDirectLightNormalization < Attribute("g_flOoNPRDirectLightNormalization"); UiType(Slider); >;
	float g_flSFXColorWarpAmount < Attribute("$SFXColorWarpAmount"); UiType(Slider); >;
	float g_flSFXDetailAmount < Attribute("$SFXDetailAmount"); UiType(Slider); >;
	float g_flSFXDetailBlendMode < Attribute("$SFXDetailBlendMode"); UiType(Slider); >;
	float g_flSFXDetailScale < Attribute("$SFXDetailTextureScale"); UiType(Slider); >;
	float g_flSFXDetailScrollX < Attribute("$SFXDetailTextureScrollX"); UiType(Slider); >;
	float g_flSFXDetailScrollY < Attribute("$SFXDetailTextureScrollY"); UiType(Slider); >;
	float g_flSFXDetailScrollZ < Attribute("$SFXDetailTextureScrollZ"); UiType(Slider); >;
	float g_flSFXMetalnessAmount < Attribute("$SFXMetalnessAmount"); UiType(Slider); >;
	float g_flSFXNormalAmount < Attribute("$SFXNormalAmount"); UiType(Slider); >;
	float g_flSFXOffsetX < Attribute("$SFXTextureOffsetX"); UiType(Slider); >;
	float g_flSFXOffsetY < Attribute("$SFXTextureOffsetY"); UiType(Slider); >;
	float g_flSFXOffsetZ < Attribute("$SFXTextureOffsetZ"); UiType(Slider); >;
	float g_flSFXRoughnessAmount < Attribute("$SFXRoughnessAmount"); UiType(Slider); >;
	float g_flSFXScale < Attribute("$SFXTextureScale"); UiType(Slider); >;
	float g_flSFXScrollX < Attribute("$SFXTextureScrollX"); UiType(Slider); >;
	float g_flSFXScrollY < Attribute("$SFXTextureScrollY"); UiType(Slider); >;
	float g_flSFXScrollZ < Attribute("$SFXTextureScrollZ"); UiType(Slider); >;
	float g_flSFXSelfIllumAmount < Attribute("$SFXSelfIllumAmount"); UiType(Slider); >;
	float g_flSFXUseModelUVs < Attribute("$SFXUseModelUVs"); UiType(Slider); >;
	[[layer_constant]] ExternalDescriptorSet g_globalLateBoundBindlessSet < Source(ExternalDescSet); Attribute("g_globalLateBoundBindlessSet"); >;
	[[layer_constant]] ExternalDescriptorSet g_lightBinnerGpuSet < Source(ExternalDescSet); Attribute("g_lightBinnerGpuSet"); >;
	float4x4 g_mAlbedoColorCorrect < Expression(MatrixColorCorrect2(g_vAlbedoContrastSaturationBrightness1,TextureAverageColor(g_tColor))); >;
	float4x4 g_mSheenTextureColorTint < Expression(MatrixColorTint3(SrgbGammaToLinear(g_vSheenColorTint1),.85,g_nSheenTextureColorTintMode1)); >;
	float4x4 g_mTextureColorTint < Expression(MatrixColorTint3(SrgbGammaToLinear(g_vColorTint1),.85,g_nTextureColorTintMode1)); >;
	int g_nIgnoreDepthTestGlowColor < Attribute("g_nIgnoreDepthTestGlowColor"); UiType(Slider); >;
	float g_nNPRSpecularSteps < Attribute("g_nNPRSpecularSteps"); UiType(Slider); >;
	Texture2D g_tAltColor_Reveal < Channel(RGB, Box(TextureAltColor1), Srgb); Channel(A, Box(TextureAltTextureReveal1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tAltTranslucency < Channel(R, Box(TextureAltTranslucency1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tAmbientOcclusion < Channel(R, Box3(TextureAmbientOcclusion1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tColor < Channel(RGB, Box(TextureColor1), Srgb); Channel(A, Box(TextureMetalness1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tColor < Channel(RGB, AlphaWeighted(TextureColor1, TextureTranslucency1), Srgb); Channel(A, PreserveCoverage(TextureTranslucency1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tColor < Channel(RGB, AlphaWeighted(TextureColor1, TextureTranslucency1), Srgb); Channel(A, Box(TextureTranslucency1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tDetail < Channel(RGBA, Box(TextureDetail1), Srgb); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tFrameBufferCopyTexture < Attribute("FrameBufferCopyTexture"); SrgbRead(false); >;
	Texture2D g_tGlass < Channel(R, Box(TextureGlassMask1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tGlowIndex < Attribute("GlowIndexTexture"); SrgbRead(false); >;
	Texture2D g_tGpuPreviewLightingBakedShadow < Attribute("GpuPreviewLightingBakedShadow"); SrgbRead(false); >;
	Texture2D g_tGpuPreviewLightingIndirectDiffuse < Attribute("GpuPreviewLightingIndirectDiffuse"); SrgbRead(false); >;
	Texture2D g_tMasks1 < Channel(R, Box(TextureDetailMask1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tMetalness < Channel(R, Box(TextureMetalness1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tNormalRoughness < Channel(RGBA, HemiOctIsoRoughness_RG_B(TextureNormal1, TextureRoughness1), Linear); OutputFormat(BC7); SrgbRead(false); >;
	Texture2D g_tNprTransmissiveColor < Channel(RGB, Box(TextureNprTramsissiveColor1), Srgb); OutputFormat(BC7); SrgbRead(true); >;
	Texture3D g_tSFXColorWarp3D < Attribute("$SFXColorWarp"); SrgbRead(false); >;
	Texture2D g_tSFXDetail < Attribute("$SFXDetail"); SrgbRead(true); >;
	Texture2D g_tSFXMetalness < Attribute("$SFXMetalness"); SrgbRead(false); >;
	Texture2D g_tSFXNormal < Attribute("$SFXNormal"); SrgbRead(false); >;
	Texture2D g_tSFXRoughness < Attribute("$SFXRoughness"); SrgbRead(false); >;
	Texture2D g_tSFXSelfIllum < Attribute("$SFXSelfIllum"); SrgbRead(true); >;
	Texture2D g_tSelfIllumMask < Channel(R, Box(TextureSelfIllumMask1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tSheen < Channel(RGB, Box(TextureSheenColor1), Srgb); Channel(A, Box(TextureSheenRoughness1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tTintMask < Channel(R, Box(TextureTintMask1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tTintMaskRimLightMask < Channel(R, Box(TextureTintMask1), Linear); Channel(G, Box(TextureRimLightMask1), Linear); OutputFormat(ATI2N); SrgbRead(false); >;
	float4 g_vAlbedoTexcoordXform < UiType(VectorText); Expression(v0 = g_flAlbedoTexcoordRotation1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vAlbedoTexcoordScale1;
		v3.xxy*float4(v1,-v2,v2,v1)); >;
	float2 g_vAlbedoTexcoordXformOffset < UiType(VectorText); Expression(v0 = g_flAlbedoTexcoordRotation1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vAlbedoTexcoordScale1;
		v4 = g_vAlbedoTexcoordOffset1;
		-.5*v3*float2(v1-v2,v2+v1)+v4+.5); >;
	float4 g_vAmbientOcclusionTexcoordXform < UiType(VectorText); Expression(v0 = g_flAmbientOcclusionTexcoordRotation1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vAmbientOcclusionTexcoordScale1;
		v3.xxy*float4(v1,-v2,v2,v1)); >;
	float2 g_vAmbientOcclusionTexcoordXformOffset < UiType(VectorText); Expression(v0 = g_flAmbientOcclusionTexcoordRotation1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vAmbientOcclusionTexcoordScale1;
		v4 = g_vAmbientOcclusionTexcoordOffset1;
		-.5*v3*float2(v1-v2,v2+v1)+v4+.5); >;
	float4 g_vDamageFlashParams < Attribute("g_vDamageFlashParams"); UiType(VectorText); >;
	float4 g_vDamageFlashSphere < Default4(0, 0, 0, -1); Attribute("g_vDamageFlashSphere"); UiType(VectorText); >;
	float4 g_vDetailTexCoordXform < UiType(VectorText); Expression(v0 = g_flDetailTexCoordRotation1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vDetailTexCoordScale1;
		v3.xxy*float4(v1,-v2,v2,v1)); >;
	float2 g_vDetailTexCoordXformOffset < UiType(VectorText); Expression(v0 = g_flDetailTexCoordRotation1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vDetailTexCoordScale1;
		v4 = g_vDetailTexCoordOffset1;
		-.5*v3*float2(v1-v2,v2+v1)+v4+.5); >;
	float3 g_vFlatOverlayColor < Default3(1, 0, 1); Attribute("FlatOverlayColor"); UiType(VectorText); >;
	float2 g_vNPRDfaoInfluenceRange < Attribute("g_vNPRDfaoInfluenceRange"); UiType(VectorText); >;
	float3 g_vNPRExposureTargets < Attribute("g_vNPRExposureTargets"); UiType(VectorText); >;
	float4 g_vNPROutlineBrightColor < Attribute("g_vNPROutlineBrightColor"); UiType(VectorText); >;
	float4 g_vNPROutlineDarkColor < Attribute("g_vNPROutlineDarkColor"); UiType(VectorText); >;
	float3 g_vNPRPrimaryLightDirection < Attribute("g_vNPRPrimaryLightDirection"); UiType(VectorText); >;
	float2 g_vNPRRimLightUpRamp < Attribute("g_vNPRRimLightUpRamp"); UiType(VectorText); >;
	float4 g_vNormalTexcoordXform < UiType(VectorText); Expression(v0 = g_flNormalTexCoordRotation1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vNormalTexcoordScale1;
		v3.xxy*float4(v1,-v2,v2,v1)); >;
	float2 g_vNormalTexcoordXformOffset < UiType(VectorText); Expression(v0 = g_flNormalTexCoordRotation1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vNormalTexcoordScale1;
		v4 = g_vNormalTexcoordOffset1;
		-.5*v3*float2(v1-v2,v2+v1)+v4+.5); >;
	float4 g_vSelfIllumTexcoordXform < UiType(VectorText); Expression(v0 = g_flSelfIllumTexcoordRotation1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vSelfIllumTexcoordScale1;
		v3.xxy*float4(v1,-v2,v2,v1)); >;
	float2 g_vSelfIllumTexcoordXformOffset < UiType(VectorText); Expression(v0 = g_flSelfIllumTexcoordRotation1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vSelfIllumTexcoordScale1;
		v4 = g_vSelfIllumTexcoordOffset1;
		-.5*v3*float2(v1-v2,v2+v1)+v4+.5); >;
	float4 g_vShaderIDColor < Source(ShaderIDColor); UiType(VectorText); >;
	float4 g_vTranslucentTexcoordXform0 < UiType(VectorText); Expression(v0 = g_flTranslucentTexcoordRotation0_1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vTranslucentTexcoordScale0_1;
		v3.xxy*float4(v1,-v2,v2,v1)); >;
	float4 g_vTranslucentTexcoordXform1 < UiType(VectorText); Expression(v0 = g_flTranslucentTexcoordRotation1_1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vTranslucentTexcoordScale1_1;
		v3.xxy*float4(v1,-v2,v2,v1)); >;
	float2 g_vTranslucentTexcoordXformOffset0 < UiType(VectorText); Expression(v0 = g_flTranslucentTexcoordRotation0_1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vTranslucentTexcoordScale0_1;
		v4 = g_vTranslucentTexcoordOffset0_1;
		-.5*v3*float2(v1-v2,v2+v1)+v4+.5); >;
	float2 g_vTranslucentTexcoordXformOffset1 < UiType(VectorText); Expression(v0 = g_flTranslucentTexcoordRotation1_1*3.1415927/180;
		v1 = cos(v0);
		v2 = sin(v0);
		v3 = g_vTranslucentTexcoordScale1_1;
		v4 = g_vTranslucentTexcoordOffset1_1;
		-.5*v3*float2(v1-v2,v2+v1)+v4+.5); >;
	
	// Alt Textures
	CreateInputTexture2D(TextureAltColor1, Srgb, 8, "", "_color", "Alt Textures,100", Default4(0.5, 0.5, 0.5, 0));
	CreateInputTexture2D(TextureAltTextureReveal1, Linear, 8, "", "_blend", "Alt Textures,100", Default4(0.5, 0.5, 0.5, 0));
	float g_flAltTextureAmount1 < UiType(Slider); UiGroup("Alt Textures,100"); >;
	float g_flAltTextureRevealSoftness1 < Default(0.05); Range(0, 0.5); UiType(Slider); UiGroup("Alt Textures,100"); >;
	
	// Translucency
	bool g_bUseSecondaryUvForAltTranslucency1 < UiType(CheckBox); UiGroup("Translucency,80 / Uvs,-1"); >;
	bool g_bUseSecondaryUvForTranslucency1 < UiType(CheckBox); UiGroup("Translucency,80 / Uvs,-1"); >;
	float g_flTranslucentScrollQuantize0_1 < UiType(Slider); UiGroup("Translucency,80 / Uvs,-1"); >;
	float g_flTranslucentScrollQuantize1_1 < UiType(Slider); UiGroup("Translucency,80 / Uvs,-1"); >;
	float g_flTranslucentTexcoordRotation0_1 < Range(0, 360); UiType(Slider); UiGroup("Translucency,80 / Uvs,-1"); >;
	float g_flTranslucentTexcoordRotation1_1 < Range(0, 360); UiType(Slider); UiGroup("Translucency,80 / Uvs,-1"); >;
	float2 g_vTranslucentScrollSpeed0_1 < Range2(-10, -10, 10, 10); UiType(VectorText); UiGroup("Translucency,80 / Uvs,-1"); >;
	float2 g_vTranslucentScrollSpeed1_1 < Range2(-10, -10, 10, 10); UiType(VectorText); UiGroup("Translucency,80 / Uvs,-1"); >;
	float2 g_vTranslucentTexcoordOffset0_1 < Range2(-1, -1, 1, 1); UiType(VectorText); UiGroup("Translucency,80 / Uvs,-1"); >;
	float2 g_vTranslucentTexcoordOffset1_1 < Range2(-1, -1, 1, 1); UiType(VectorText); UiGroup("Translucency,80 / Uvs,-1"); >;
	float2 g_vTranslucentTexcoordScale0_1 < Default2(1, 1); Range2(0, 0, 8, 8); UiType(VectorText); UiGroup("Translucency,80 / Uvs,-1"); >;
	float2 g_vTranslucentTexcoordScale1_1 < Default2(1, 1); Range2(0, 0, 8, 8); UiType(VectorText); UiGroup("Translucency,80 / Uvs,-1"); >;
	CreateInputTexture2D(TextureAltTranslucency1, Linear, 8, "", "_trans", "Translucency,80", Default4(1, 1, 1, 0));
	CreateInputTexture2D(TextureTranslucency1, Linear, 8, "", "_trans", "Translucency,80", Default4(1, 1, 1, 0));
	float g_flAlphaAnglePower1 < Range(-8, 8); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flAlphaBoostDistance1 < Default(20000); Range(5000, 20000); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flAlphaBoostStrength1 < Default(3); Range(1, 20); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flAlphaTestReference1 < Default(0.5); Range(0.01, 0.99); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flCloakBlurAmount1 < Default(0.005); Range(0, 0.1); UiStep(0.001); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flCloakBlurFactorMaxRoughness1 < Default(1); Range(0, 4); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flCloakBlurFactorMinRoughness1 < Default(1); Range(0, 4); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flCloakBlurNoiseAmount1 < Default(0.5); Range(0, 8); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flCloakFactor1 < Default(1); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flCloakIntensity1 < Default(0.85); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flCloakRefractAmount1 < Default(0.075); Range(-1, 1); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flFullyCloakedRefractFactor1 < Default(1); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flOpacityScale1 < Default(1); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flUnlitAdditiveScale1 < Default(1); Range(0, 32); UiType(Slider); UiGroup("Translucency,80"); Expression(F_ADDITIVE_BLEND ? this : 1); UiVisibility(F_ADDITIVE_BLEND ? 1 : 0); >;
	int g_nTranslucencyBlendMode1 < Range(0, 2); Attribute("0=Multiply,1=Add,2=Subtract"); UiType(Slider); UiGroup("Translucency,80"); >;
	float3 g_vCloakColorTint1 < Default3(1, 1, 1); UiType(Color); UiGroup("Translucency,80"); >;
	
	// Occlusion
	float g_flAmbientOcclusionTexcoordRotation1 < Range(0, 360); UiType(Slider); UiGroup("Occlusion,50 / Uvs,-1"); >;
	float2 g_vAmbientOcclusionTexcoordOffset1 < Range2(-1, -1, 1, 1); UiType(VectorText); UiGroup("Occlusion,50 / Uvs,-1"); >;
	float2 g_vAmbientOcclusionTexcoordScale1 < Default2(1, 1); Range2(0, 0, 8, 8); UiType(VectorText); UiGroup("Occlusion,50 / Uvs,-1"); >;
	CreateInputTexture2D(TextureAmbientOcclusion1, Linear, 8, "", "_ao", "Occlusion,50", Default4(1, 1, 1, 0));
	bool g_bAcceptSsao1 < Default(1); UiType(CheckBox); UiGroup("Occlusion,50"); >;
	bool g_bUseSecondaryUvForAmbientOcclusion1 < UiType(CheckBox); UiGroup("Occlusion,50"); >;
	
	// Color
	float g_flAlbedoScrollQuantize1 < UiType(Slider); UiGroup("Color,10 / Uvs,-1"); >;
	float g_flAlbedoTexcoordRotation1 < Range(0, 360); UiType(Slider); UiGroup("Color,10 / Uvs,-1"); >;
	float2 g_vAlbedoScrollSpeed1 < Range2(-10, -10, 10, 10); UiType(VectorText); UiGroup("Color,10 / Uvs,-1"); >;
	float2 g_vAlbedoTexcoordOffset1 < Range2(-1, -1, 1, 1); UiType(VectorText); UiGroup("Color,10 / Uvs,-1"); >;
	float2 g_vAlbedoTexcoordScale1 < Default2(1, 1); Range2(0, 0, 8, 8); UiType(VectorText); UiGroup("Color,10 / Uvs,-1"); >;
	CreateInputTexture2D(TextureColor1, Srgb, 8, "", "_color", "Color,10", Default4(0.5, 0.5, 0.5, 0));
	CreateInputTexture2D(TextureTintMask1, Linear, 8, "", "_mask", "Color,10", Default4(1, 1, 1, 0));
	bool g_bApplyTintToVertexColors1 < UiType(CheckBox); UiGroup("Color,10"); >;
	bool g_bMaskColorTint1 < Default(1); UiType(CheckBox); UiGroup("Color,10"); >;
	bool g_bMaskVertexColorTint1 < Default(1); UiType(CheckBox); UiGroup("Color,10"); >;
	float g_fVertexColorStrength1 < Default(1); UiType(Slider); UiGroup("Color,10"); >;
	int g_nTextureColorTintMode1 < Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Multiply,1=Preserve Luminance,2=Mod2X"); UiType(Enum); UiGroup("Color,10"); >;
	float3 g_vAlbedoContrastSaturationBrightness1 < Default3(1, 1, 1); Range3(0, 0, 0, 2, 2, 2); Attribute("TextureColor1"); UiType(ColorCorrection); UiGroup("Color,10"); >;
	float3 g_vColorTint1 < Default3(1, 1, 1); UiType(Color); UiGroup("Color,10"); >;
	
	// Detail
	bool g_bUseSecondaryUvForDetail1 < UiType(CheckBox); UiGroup("Detail,60"); >;
	float g_flDetailBlendFactor1 < Default(1); UiType(Slider); UiGroup("Detail,60"); >;
	float g_flDetailTexCoordRotation1 < Range(0, 360); UiType(Slider); UiGroup("Detail,60"); >;
	int g_nDetailBlendMode1 < Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Add,1=Add Self Illum (requires self illum),2=Mod2X"); UiType(Enum); UiGroup("Detail,60"); >;
	float3 g_vDetailColorTint1 < Default3(1, 1, 1); UiType(Color); UiGroup("Detail,60"); Expression(SrgbGammaToLinear(this)); >;
	float2 g_vDetailTexCoordOffset1 < Range2(-1, -1, 1, 1); UiType(VectorText); UiGroup("Detail,60"); >;
	float2 g_vDetailTexCoordScale1 < Default2(1, 1); Range2(0, 0, 8, 8); UiType(VectorText); UiGroup("Detail,60"); >;
	CreateInputTexture2D(TextureDetail1, Srgb, 8, "", "_detail", "Detail,80/10", Default4(1, 1, 1, 1));
	CreateInputTexture2D(TextureDetailMask1, Linear, 8, "", "_detailmask", "Detail,80/20", Default4(1, 1, 1, 1));
	
	// Glass
	CreateInputTexture2D(TextureGlassMask1, Linear, 8, "", "_mask", "Glass,53", Default4(1, 0, 0, 0));
	float g_flGlassReflectance1 < Default(0.04); UiType(Slider); UiGroup("Glass,53"); >;
	
	// Metalness
	CreateInputTexture2D(TextureMetalness1, Linear, 8, "", "_metal", "Metalness,40", Default4(0, 0, 0, 0));
	
	// Normal and Roughness
	float g_flNormalAndRoughnessScrollQuantize1 < UiType(Slider); UiGroup("Normal and Roughness,30 / UVs,-1"); >;
	float g_flNormalTexcoordRotation1 < Range(0, 360); UiType(Slider); UiGroup("Normal and Roughness,30 / UVs,-1"); >;
	float2 g_vNormalAndRoughnessScrollSpeed1 < Range2(-10, -10, 10, 10); UiType(VectorText); UiGroup("Normal and Roughness,30 / UVs,-1"); >;
	float2 g_vNormalTexcoordOffset1 < Range2(-1, -1, 1, 1); UiType(VectorText); UiGroup("Normal and Roughness,30 / UVs,-1"); >;
	float2 g_vNormalTexcoordScale1 < Default2(1, 1); Range2(0, 0, 8, 8); UiType(VectorText); UiGroup("Normal and Roughness,30 / UVs,-1"); >;
	CreateInputTexture2D(TextureNormal1, Linear, 8, "NormalizeNormals", "_normal", "Normal and Roughness,30", Default4(0.5, 0.5, 1, 0));
	CreateInputTexture2D(TextureRoughness1, Linear, 8, "Inverse", "_rough", "Normal and Roughness,30", Default4(0.5, 0.5, 0.5, 0));
	
	// NPR
	float g_fSolidOutlineVertexColorTint1 < UiType(Slider); UiGroup("NPR,100 / NPR Outline, 30"); UiVisibility(!F_DISABLE_NPR_OUTLINE); >;
	float3 g_vSolidOutlineTint1 < Default3(0.1, 0.1, 0.1); UiType(Color); UiGroup("NPR,100 / NPR Outline, 30"); Expression(SrgbGammaToLinear(this)); UiVisibility(!F_DISABLE_NPR_OUTLINE); >;
	CreateInputTexture2D(TextureRimLightMask1, Linear, 8, "", "_mask", "NPR,100 / NPR Rim Light, 40", Default4(1, 1, 1, 0));
	float g_flNPRRimOcclusionDepthToleranceMin1 < Default(2.5); Range(0.5, 10); UiType(Slider); UiGroup("NPR,100 / NPR Rim Light, 40"); >;
	float g_flNPRRimOcclusionDepthToleranceRange1 < Default(0.5); Range(0.5, 10); UiType(Slider); UiGroup("NPR,100 / NPR Rim Light, 40"); >;
	float3 g_vNPRRimLightTint1 < Default3(1, 1, 1); UiType(Color); UiGroup("NPR,100 / NPR Rim Light, 40"); Expression(SrgbGammaToLinear(this)); >;
	CreateInputTexture2D(TextureNprTramsissiveColor1, Srgb, 8, "", "_color", "NPR,100 / NPR Transmissive, 50", "materials/default/default_black_mask.tga");
	
	// Self Illum
	float g_flSelfIllumFresnelMaskExponent1 < Default(5); Range(0.001, 10); UiType(Slider); UiGroup("Self Illum,70 / Fresnel Mask,-2"); UiVisibility(F_SELF_ILLUM ? 1 : 0); >;
	float2 g_vSelfIllumFresnelMaskRange1 < Default2(0, 1); UiType(VectorText); UiGroup("Self Illum,70 / Fresnel Mask,-2"); UiVisibility(F_SELF_ILLUM ? 1 : 0); >;
	float3 g_vSelfIllumFresnelMaskTint1 < Default3(1, 1, 1); UiType(Color); UiGroup("Self Illum,70 / Fresnel Mask,-2"); UiVisibility(F_SELF_ILLUM ? 1 : 0); >;
	bool g_bUseSecondaryUvForSelfIllum1 < UiType(CheckBox); UiGroup("Self Illum,70 / UVs,-1"); UiVisibility(F_SELF_ILLUM); >;
	float g_flSelfIllumScrollQuantize1 < UiType(Slider); UiGroup("Self Illum,70 / UVs,-1"); UiVisibility(F_SELF_ILLUM); >;
	float g_flSelfIllumTexcoordRotation1 < Range(0, 360); UiType(Slider); UiGroup("Self Illum,70 / UVs,-1"); UiVisibility(F_SELF_ILLUM); >;
	float2 g_vSelfIllumScrollSpeed1 < Range2(-10, -10, 10, 10); UiType(VectorText); UiGroup("Self Illum,70 / UVs,-1"); UiVisibility(F_SELF_ILLUM); >;
	float2 g_vSelfIllumTexcoordOffset1 < Range2(-1, -1, 1, 1); UiType(VectorText); UiGroup("Self Illum,70 / UVs,-1"); UiVisibility(F_SELF_ILLUM); >;
	float2 g_vSelfIllumTexcoordScale1 < Default2(1, 1); Range2(0, 0, 8, 8); UiType(VectorText); UiGroup("Self Illum,70 / UVs,-1"); UiVisibility(F_SELF_ILLUM); >;
	CreateInputTexture2D(TextureSelfIllumMask1, Linear, 8, "", "_mask", "Self Illum,70", Default4(0, 0, 0, 0));
	float g_flOverrideBloomAmount1 < Default(1); Range(0, 20); UiType(Slider); UiGroup("Self Illum,70"); UiVisibility(F_OVERRIDE_BLOOM_AMOUNT ? 1 : 0); >;
	float g_flSelfIllumAlbedoFactor1 < Default(1); UiType(Slider); UiGroup("Self Illum,70"); UiVisibility(F_SELF_ILLUM ? 1 : 0); >;
	float g_flSelfIllumScale1 < Range(0, 10); UiType(Slider); UiGroup("Self Illum,70"); UiVisibility(F_SELF_ILLUM ? 1 : 0); >;
	float3 g_vSelfIllumTint1 < Default3(1, 1, 1); UiType(Color); UiGroup("Self Illum,70"); UiVisibility(F_SELF_ILLUM ? 1 : 0); >;
	
	// Sheen
	CreateInputTexture2D(TextureSheenColor1, Srgb, 8, "", "_sheen", "Sheen,51", Default4(0.5, 0.5, 0.5, 0));
	CreateInputTexture2D(TextureSheenRoughness1, Linear, 8, "", "_rough", "Sheen,51", Default4(0.5, 0.5, 0.5, 0));
	bool g_bSheenMaskColorTint1 < Default(1); UiType(CheckBox); UiGroup("Sheen,51"); >;
	bool g_bSheenMaskVertexColorTint1 < Default(1); UiType(CheckBox); UiGroup("Sheen,51"); >;
	float g_fSheenVertexColorStrength1 < Default(1); UiType(Slider); UiGroup("Sheen,51"); >;
	int g_nSheenTextureColorTintMode1 < Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Multiply,1=Preserve Luminance,2=Mod2X"); UiType(Enum); UiGroup("Sheen,51"); >;
	float3 g_vSheenColorTint1 < Default3(1, 1, 1); UiType(Color); UiGroup("Sheen,51"); >;
	
	// Rendering
	bool g_bAlwaysHolePunch1 < UiType(CheckBox); UiGroup("Rendering,200"); >;
	bool g_bCustomHolePunch1 < UiType(CheckBox); UiGroup("Rendering,200"); >;
	float g_flCubemapFogAmount1 < Default(1); UiType(Slider); UiGroup("Rendering,200"); >;
	float g_flGradientFogAmount1 < Default(1); UiType(Slider); UiGroup("Rendering,200"); >;
	float g_flVolumeFogAmount1 < Default(1); UiType(Slider); UiGroup("Rendering,200"); >;
	
	// Fog
	float g_flCubemapFogStrength1 < Default(1); UiType(Slider); UiGroup("Fog,300"); >;
	float g_flGradientFogStrength1 < Default(1); UiType(Slider); UiGroup("Fog,300"); >;
	float g_flVolumeFogStrength1 < Default(1); UiType(Slider); UiGroup("Fog,300"); >;
	
	#if (S_ALPHA_TEST == 1)
		Texture2D g_tColor < Channel(RGB, AlphaWeighted(TextureColor1, TextureTranslucency1), Srgb); Channel(A, PreserveCoverage(TextureTranslucency1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	#endif
	#if (S_TRANSLUCENT == 1)
		RenderState(CullMode, F_RENDER_BACKFACES ? None : Back);
		RenderState(DepthFunc, GreaterEqual);
		RenderState(DepthWriteEnable, F_DISABLE_DEPTH_WRITE ? false : true);
		Texture2D g_tColor < Channel(RGB, AlphaWeighted(TextureColor1, TextureTranslucency1), Srgb); Channel(A, Box(TextureTranslucency1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	#endif
	#if (S_DETAIL == 1)
		RenderState(CullMode, F_RENDER_BACKFACES ? None : Back);
	#endif
	#if (S_MODE_DEPTH == 1)
		RenderState(CullMode, F_RENDER_BACKFACES ? None : Back);
		RenderState(StencilRef, 6);
	#endif
	#if (S_MODE_TOOLS_WIREFRAME == 1)
		Texture2D g_tColor < Channel(RGB, Box(TextureColor1), Srgb); Channel(A, Box(TextureMetalness1), Linear); OutputFormat(BC7); SrgbRead(true); >;
		RenderState(CullMode, (exists(ShaderVar_WireframeBackfaces) && ShaderVar_WireframeBackfaces) ? None : F_RENDER_BACKFACES ? None : Back);
		RenderState(DepthFunc, GreaterEqual);
		RenderState(DepthWriteEnable, false);
	#endif
	#if (S_MODE_OUTLINE == 1)
		RenderState(StencilRef, 6);
		RenderState(StencilRef, 16);
	#endif
	#if (S_CLOAK == 1)
		RenderState(CullMode, F_RENDER_BACKFACES ? None : Back);
		RenderState(DepthFunc, GreaterEqual);
		RenderState(DepthWriteEnable, F_DISABLE_DEPTH_WRITE ? false : true);
		RenderState(StencilRef, 2);
		RenderState(StencilWriteMask, 2);
	#endif
	#if (S_GLASS == 1)
		RenderState(CullMode, F_RENDER_BACKFACES ? None : Back);
		RenderState(DepthFunc, GreaterEqual);
		RenderState(DepthWriteEnable, F_DISABLE_DEPTH_WRITE ? false : true);
	#endif
	#if (S_ENABLE_TEXTURE_TRANSFORMS == 1)
		RenderState(CullMode, F_RENDER_BACKFACES ? None : Back);
	#endif
	#if (S_SHADER_QUALITY == 1)
		RenderState(CullMode, F_RENDER_BACKFACES ? None : Back);
	#endif
	#if (S_MODE_TOOLS_VIS == 1)
		RenderState(CullMode, F_RENDER_BACKFACES ? None : Back);
	#endif
	#if (S_UNLIT == 1)
		RenderState(CullMode, F_RENDER_BACKFACES ? None : Back);
		RenderState(DepthFunc, GreaterEqual);
		RenderState(DepthWriteEnable, F_DISABLE_DEPTH_WRITE ? false : true);
	#endif
	
	// Variant parameters
	RenderState(DepthFunc, Always);
	RenderState(DepthFunc, (F_DISABLE_DEPTH_WRITE || F_DISABLE_Z_PREPASS) ? GreaterEqual : Equal);
	RenderState(DepthWriteEnable, (F_DISABLE_DEPTH_WRITE && !F_DISABLE_Z_PREPASS) ? false : true);
	RenderState(StencilWriteMask, 6);
	
	// SPIR-V reflection failed for backend HLSL:
	// cbuffer ID 5618 (name: _Globals_), member index 10 (name: g_vSelfIllumTint1) cannot be expressed with either HLSL packing layout or packoffset.
	//
	// Re-attempting reflection with the GLSL backend.
	
	// Source 2 Viewer - https://valveresourceformat.github.io
	// SPIR-V source, GLSL reflection with SPIRV-Cross by KhronosGroup
	
	#version 460
	#extension GL_EXT_samplerless_texture_functions : require
	
	struct _1033
	{
	    float _m0;
	    vec3 _m1;
	};
	
	layout(set = 1) uniform _1033 PerViewConstantBuffer_t;
	
	struct _2948
	{
	    uint g_sAniso;
	    uint g_sTrilinearWrap;
	    uint g_tColor;
	    uint g_tTintMask;
	    uint g_tNormalRoughness;
	    uint g_tSelfIllumMask;
	    int g_bOverrideBloomAmount;
	    int g_bUseFrontFaceNormalsForBackFaces;
	    int g_bAcceptSsao1;
	    int g_bAlwaysHolePunch1;
	    vec3 g_vSelfIllumTint1;
	    float g_flSelfIllumScale1;
	    float g_flSelfIllumAlbedoFactor1;
	    float g_flOverrideBloomAmount1;
	    vec3 g_vSelfIllumFresnelMaskTint1;
	    vec2 g_vSelfIllumFresnelMaskRange1;
	    float g_flSelfIllumFresnelMaskExponent1;
	    int g_bSelfIllum;
	    int g_bMaskColorTint1;
	    int g_bMaskVertexColorTint1;
	    int g_bApplyTintToVertexColors1;
	    float g_fVertexColorStrength1;
	    vec2 g_vAlbedoScrollSpeed1;
	    float g_flAlbedoScrollQuantize1;
	    mat4 g_mTextureColorTint;
	    mat4 g_mAlbedoColorCorrect;
	    vec2 g_vNormalAndRoughnessScrollSpeed1;
	    float g_flNormalAndRoughnessScrollQuantize1;
	    vec2 g_vSelfIllumScrollSpeed1;
	    float g_flSelfIllumScrollQuantize1;
	    int g_bUseSecondaryUvForSelfIllum1;
	};
	
	layout(set = 1) uniform _2948 _Globals_;
	
	struct _1409
	{
	    uint _m0;
	    ivec2 _m1;
	    float _m2;
	    vec4 _m3;
	    vec4 _m4;
	    vec4 _m5;
	};
	
	layout(set = 1) uniform _1409 PerViewConstantBufferCitadel_t;
	
	layout(set = 4, binding = 46) uniform texture2D g_bindless_Texture2D_float4[65536];
	layout(set = 4, binding = 29) uniform sampler g_bindless_Sampler[2048];
	
	layout(location = 2) in vec3 input_2;
	layout(location = 0) in vec3 input_0;
	layout(location = 1) in vec4 input_1;
	layout(location = 3) in vec4 input_3;
	layout(location = 4) in vec4 input_4;
	layout(location = 0) out vec4 output_0;
	layout(location = 1) out vec4 output_1;
	layout(location = 2) out vec4 output_2;
	layout(location = 3) out vec2 output_3;
	
	void main()
	{
	    if (_Globals_.g_bAlwaysHolePunch1 != 0)
	    {
	        vec3 _23353 = (input_2.xyz + PerViewConstantBuffer_t._m1.xyz).xyz;
	        float _21709;
	        do
	        {
	            bool _12885;
	            if (PerViewConstantBufferCitadel_t._m3.w > 0.0)
	            {
	                _12885 = true;
	            }
	            else
	            {
	                _12885 = PerViewConstantBufferCitadel_t._m4.w > 0.0;
	            }
	            if (_12885)
	            {
	                vec3 _8407 = PerViewConstantBufferCitadel_t._m4.xyz - PerViewConstantBufferCitadel_t._m3.xyz;
	                float _15380 = saturate(dot(_23353 - PerViewConstantBufferCitadel_t._m3.xyz, normalize(_8407)) / length(_8407));
	                float _8523 = mix(PerViewConstantBufferCitadel_t._m3.w, PerViewConstantBufferCitadel_t._m4.w, _15380);
	                float _19396 = length(_23353 - mix(PerViewConstantBufferCitadel_t._m3.xyz, PerViewConstantBufferCitadel_t._m4.xyz, vec3(_15380)));
	                if (_19396 < _8523)
	                {
	                    _21709 = mix(PerViewConstantBufferCitadel_t._m5.y, 1.0, pow((saturate((_19396 - _8523) / ((_8523 * PerViewConstantBufferCitadel_t._m5.x) - _8523)) * (-1.0)) + 1.0, 2.0));
	                    break;
	                }
	            }
	            _21709 = 1.0;
	            break;
	        } while(false);
	        if (_21709 < fract(texelFetch(g_bindless_Texture2D_float4[PerViewConstantBufferCitadel_t._m0], ivec3(ivec2(gl_FragCoord.xy) & PerViewConstantBufferCitadel_t._m1, 0).xy, 0).x + PerViewConstantBufferCitadel_t._m2))
	        {
	            discard;
	        }
	    }
	    bool _21316;
	    if (!gl_FrontFacing)
	    {
	        _21316 = _Globals_.g_bUseFrontFaceNormalsForBackFaces == 0;
	    }
	    else
	    {
	        _21316 = false;
	    }
	    float _12157 = 1.0 / length(input_0);
	    vec3 _11587 = input_0 * _12157;
	    vec3 _19363;
	    if (_21316)
	    {
	        _19363 = _11587 * (-1.0);
	    }
	    else
	    {
	        _19363 = _11587;
	    }
	    float _7467;
	    if (_Globals_.g_flAlbedoScrollQuantize1 != 0.0)
	    {
	        _7467 = round(PerViewConstantBuffer_t._m0 / _Globals_.g_flAlbedoScrollQuantize1) * _Globals_.g_flAlbedoScrollQuantize1;
	    }
	    else
	    {
	        _7467 = PerViewConstantBuffer_t._m0;
	    }
	    vec2 _11084 = (input_1.xy + fract(_Globals_.g_vAlbedoScrollSpeed1 * _7467)).xy;
	    vec4 _19068 = texture(sampler2D(g_bindless_Texture2D_float4[_Globals_.g_tTintMask], g_bindless_Sampler[_Globals_.g_sAniso]), _11084);
	    float _17476 = _19068.x;
	    vec4 _19414 = texture(sampler2D(g_bindless_Texture2D_float4[_Globals_.g_tColor], g_bindless_Sampler[_Globals_.g_sAniso]), _11084);
	    vec3 _14791 = _19414.xyz;
	    vec3 _21710;
	    if (_Globals_.g_bApplyTintToVertexColors1 != 0)
	    {
	        _21710 = mix(_14791, _14791 * input_3.xyz, vec3(((_Globals_.g_bMaskVertexColorTint1 != 0) ? _17476 : 1.0) * _Globals_.g_fVertexColorStrength1));
	    }
	    else
	    {
	        _21710 = _14791;
	    }
	    vec3 _13630 = (vec4(_21710, 1.0) * _Globals_.g_mAlbedoColorCorrect).xyz;
	    vec3 _20944 = mix(_13630, (vec4(_13630, 1.0) * _Globals_.g_mTextureColorTint).xyz, vec3((_Globals_.g_bMaskColorTint1 != 0) ? _17476 : 1.0));
	    vec3 _21785;
	    if (_Globals_.g_bApplyTintToVertexColors1 == 0)
	    {
	        _21785 = mix(_20944, _20944 * input_3.xyz, vec3(((_Globals_.g_bMaskVertexColorTint1 != 0) ? _17476 : 1.0) * _Globals_.g_fVertexColorStrength1));
	    }
	    else
	    {
	        _21785 = _20944;
	    }
	    float _7468;
	    if (_Globals_.g_flNormalAndRoughnessScrollQuantize1 != 0.0)
	    {
	        _7468 = round(PerViewConstantBuffer_t._m0 / _Globals_.g_flNormalAndRoughnessScrollQuantize1) * _Globals_.g_flNormalAndRoughnessScrollQuantize1;
	    }
	    else
	    {
	        _7468 = PerViewConstantBuffer_t._m0;
	    }
	    vec4 _19372 = texture(sampler2D(g_bindless_Texture2D_float4[_Globals_.g_tNormalRoughness], g_bindless_Sampler[_Globals_.g_sAniso]), (input_1.xy + fract(_Globals_.g_vNormalAndRoughnessScrollSpeed1.xy * _7468)).xy);
	    float _16000 = _19372.x;
	    float _19720 = _19372.y;
	    float _16783 = (_16000 + _19720) - 1.00392162799835205078125;
	    float _11176 = _16000 - _19720;
	    vec3 _13706 = normalize(vec3(vec2(_16783, _11176), (1.0 - abs(_16783)) - abs(_11176)));
	    vec3 _9822 = abs(_13706);
	    vec2 _16475 = (-vec2(_13706.x, (-1.0) * _13706.y)) / vec2(max(_9822.z, 0.0078125 * max(_9822.x, _9822.y)));
	    vec3 _24566 = normalize(_19363 - (((input_4.xyz * _12157) * _16475.x) + (((cross(input_0, input_4.xyz) * ((input_4.w > 0.0) ? 1.0 : (-1.0))) * _12157) * _16475.y)));
	    bool _14876 = _Globals_.g_bSelfIllum != 0;
	    float _13136;
	    float _16343;
	    vec3 _16863;
	    if (_14876)
	    {
	        vec2 _21711;
	        if (_Globals_.g_bUseSecondaryUvForSelfIllum1 != 0)
	        {
	            _21711 = input_1.zw;
	        }
	        else
	        {
	            _21711 = input_1.xy;
	        }
	        float _7469;
	        if (_Globals_.g_flSelfIllumScrollQuantize1 != 0.0)
	        {
	            _7469 = round(PerViewConstantBuffer_t._m0 / _Globals_.g_flSelfIllumScrollQuantize1) * _Globals_.g_flSelfIllumScrollQuantize1;
	        }
	        else
	        {
	            _7469 = PerViewConstantBuffer_t._m0;
	        }
	        _13136 = _Globals_.g_flSelfIllumScale1;
	        _16343 = texture(sampler2D(g_bindless_Texture2D_float4[_Globals_.g_tSelfIllumMask], g_bindless_Sampler[_Globals_.g_sTrilinearWrap]), (_21711 + fract(_Globals_.g_vSelfIllumScrollSpeed1.xy * _7469)).xy).x;
	        _16863 = mix(_Globals_.g_vSelfIllumTint1.xyz, _Globals_.g_vSelfIllumTint1.xyz * _21785.xyz, vec3(_Globals_.g_flSelfIllumAlbedoFactor1));
	    }
	    else
	    {
	        _13136 = 0.0;
	        _16343 = 1.0;
	        _16863 = vec3(1.0);
	    }
	    vec3 _11008;
	    vec3 _13456;
	    if (_14876)
	    {
	        vec3 _22811 = mix(_Globals_.g_vSelfIllumFresnelMaskTint1, vec3(1.0), vec3(saturate((pow(max(0.0, dot(-normalize(input_2), _24566)), _Globals_.g_flSelfIllumFresnelMaskExponent1) - _Globals_.g_vSelfIllumFresnelMaskRange1.x) / (_Globals_.g_vSelfIllumFresnelMaskRange1.y - _Globals_.g_vSelfIllumFresnelMaskRange1.x))));
	        _11008 = _16863 * _22811;
	        _13456 = _21785 * mix(vec3(1.0), _22811, vec3(_16343));
	    }
	    else
	    {
	        _11008 = _16863;
	        _13456 = _21785;
	    }
	    float _13201 = _16343 * _13136;
	    vec3 _13298 = mix(_13456.xyz, _11008.xyz, vec3(_16343 * saturate(_13136)));
	    float _8768;
	    if (_Globals_.g_bOverrideBloomAmount != 0)
	    {
	        _8768 = saturate((_Globals_.g_flOverrideBloomAmount1 * _16343) * 0.0500000007450580596923828125);
	    }
	    else
	    {
	        _8768 = 0.0;
	    }
	    vec3 _14631 = _13298 * _13201;
	    float _19929 = max(_13201, max(_14631.x, max(_14631.y, _14631.z)));
	    float _16190 = saturate(_19929 * 0.100000001490116119384765625);
	    float _19133;
	    if (_16190 != 0.0)
	    {
	        _19133 = _16190 + ((texelFetch(g_bindless_Texture2D_float4[PerViewConstantBufferCitadel_t._m0], ivec3(ivec2(uvec2(gl_FragCoord.xy).xy & uvec2(PerViewConstantBufferCitadel_t._m1)), 0).xy, 0).xyz * 0.0039215688593685626983642578125) - vec3(0.00196078442968428134918212890625)).z;
	    }
	    else
	    {
	        _19133 = _16190;
	    }
	    output_0 = vec4((_24566.xyz * 0.5) + vec3(0.5), 0.0);
	    output_1 = vec4(((_13298 * 0.100000001490116119384765625) + _14631) / vec3(0.100000001490116119384765625 + _19929), float(uint((_Globals_.g_bAcceptSsao1 != 0) ? 32 : 0)) * 0.0039215688593685626983642578125);
	    output_2 = vec4(_19372.z, _8768, _19133, _19414.w);
	    output_3 = vec2(0.0);
	}
	
	
	// ---------  SPIRV -> HLSL end  --------- 
	
	
	
	BoolAttribute(BindlessResources, true);
	BoolAttribute(environmentmapped, true);
	BoolAttribute(environmentmappeddynamic, true);
	TextureAttribute(RepresentativeTexture, g_tColor);
	BoolAttribute(SupportsLightmapping, (F_USE_STATUS_EFFECTS_PROXY || F_UNLIT || F_USE_NPR_LIGHTING || F_CLOAK || F_GLASS || F_ADVANCED_TRANSLUCENCY) ? 0 : 1);
	BoolAttribute(SupportsMappingDimensions, true);
	BoolAttribute(alphatest, F_ALPHA_TEST);
	BoolAttribute(translucent, F_TRANSLUCENT || F_CLOAK || F_GLASS);
	BoolAttribute(mapbuilder_donotcollapse, F_TRANSLUCENT || F_CLOAK);
	BoolAttribute(renderbackfaces, F_RENDER_BACKFACES);
	BoolAttribute(bWantsFBCopyTexture, F_CLOAK || F_GLASS);
	BoolAttribute(NoZPrepass, F_DISABLE_Z_PREPASS);
	BoolAttribute(DoNotCastShadows, F_DO_NOT_CAST_SHADOWS ? 1 : 0);
	StringAttribute(MaterialLayerType, pbr);
	IntAttribute(MaterialLayerCount, F_MATERIAL_VARIANT);
	StringAttribute(MaterialLayerRefType, pbr);
	
}

RTX
{
	StaticCombo( S_MODE_DEPTH, 0..1 );
	StaticCombo( S_MODE_OUTLINE, 0..1 );
	StaticCombo( S_MODE_TOOLS_WIREFRAME, 0..1 );
	StaticCombo( S_USE_NPR_LIGHTING, F_USE_NPR_LIGHTING );
	StaticCombo( S_USE_STATUS_EFFECTS_PROXY, F_USE_STATUS_EFFECTS_PROXY );
	StaticCombo( S_JITTER_VERTICES, F_JITTER_VERTICES );
	StaticCombo( S_PAINT_VERTEX_COLORS, F_PAINT_VERTEX_COLORS );
	StaticCombo( S_VERTEX_COLOR, F_VERTEX_COLOR );
	StaticCombo( S_SECONDARY_UV, F_SECONDARY_UV );
	StaticCombo( S_ALPHA_TEST, F_ALPHA_TEST );
	StaticCombo( S_TRANSLUCENT, F_TRANSLUCENT );
	StaticCombo( S_SHEEN, F_SHEEN );
	StaticCombo( S_GLASS, F_GLASS );
	StaticCombo( S_ENABLE_TEXTURE_TRANSFORMS, F_ENABLE_TEXTURE_TRANSFORMS );
	StaticCombo( S_DETAIL, F_DETAIL );
	StaticComboRule( Allow1( S_MODE_DEPTH, S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME ) );
	StaticComboRule( Requires( S_MODE_OUTLINE, S_USE_NPR_LIGHTING ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_USE_NPR_LIGHTING ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_USE_STATUS_EFFECTS_PROXY ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_PAINT_VERTEX_COLORS ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_VERTEX_COLOR ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_SECONDARY_UV ) );
	StaticComboRule( Allow1( S_MODE_OUTLINE, S_SECONDARY_UV ) );
	StaticComboRule( Allow1( S_MODE_OUTLINE, S_ENABLE_TEXTURE_TRANSFORMS ) );
	StaticComboRule( Allow1( S_MODE_OUTLINE, S_DETAIL ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_DETAIL ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_ENABLE_TEXTURE_TRANSFORMS ) );
	StaticComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, S_SHEEN ) );
	StaticComboRule( Allow0( S_MODE_DEPTH ) );
	StaticComboRule( Allow0( S_MODE_OUTLINE ) );
	StaticComboRule( Allow0( S_MODE_TOOLS_WIREFRAME ) );
	StaticComboRule( Allow0( S_DETAIL ) );
	StaticComboRule( Allow0( S_ENABLE_TEXTURE_TRANSFORMS ) );
	StaticComboRule( Allow0( S_USE_NPR_LIGHTING ) );
	StaticComboRule( Allow0( S_USE_STATUS_EFFECTS_PROXY ) );
	StaticComboRule( Allow0( S_JITTER_VERTICES ) );
	StaticComboRule( Allow0( S_SHEEN ) );
	StaticComboRule( Allow0( S_SECONDARY_UV ) );
	StaticComboRule( Allow0( S_VERTEX_COLOR ) );
	StaticComboRule( Allow0( S_PAINT_VERTEX_COLORS ) );
	StaticComboRule( Allow1( S_TRANSLUCENT, S_ALPHA_TEST ) );
	StaticComboRule( Allow1( S_VERTEX_COLOR, S_PAINT_VERTEX_COLORS ) );
	StaticComboRule( Allow1( S_SHEEN, S_GLASS, S_PAINT_VERTEX_COLORS ) );
	StaticComboRule( Allow1( S_SHEEN, S_GLASS, S_TRANSLUCENT ) );
	StaticComboRule( Allow1( S_SHEEN, S_GLASS ) );
	StaticComboRule( Allow1( S_SHEEN, S_GLASS, S_DETAIL ) );
	StaticComboRule( Allow1( S_SHEEN, S_GLASS ) );
	StaticComboRule( Allow1( S_PAINT_VERTEX_COLORS, S_DETAIL ) );
	DynamicCombo( D_OUTPUT_MOTION_VECTORS, 0..1 );
	DynamicCombo( D_USE_STATUS_EFFECTS_PROXY, 0..1 );
	DynamicCombo( D_COMPRESSED_NORMALS_AND_TANGENTS, 0..1 );
	DynamicCombo( D_GLITCH, 0..1 );
	DynamicCombo( D_CS_VERTEX_ANIMATION, 0..1 );
	DynamicCombo( D_BAKED_LIGHTING_FROM_LIGHTMAP, 0..1 );
	DynamicCombo( D_BAKED_LIGHTING_FROM_VERTEX_STREAM, 0..1 );
	DynamicComboRule( Allow1( S_MODE_TOOLS_WIREFRAME, D_OUTPUT_MOTION_VECTORS ) );
	DynamicComboRule( Requires( D_USE_STATUS_EFFECTS_PROXY, S_USE_STATUS_EFFECTS_PROXY ) );
	DynamicComboRule( Requires( D_GLITCH, S_USE_STATUS_EFFECTS_PROXY ) );
	DynamicComboRule( Allow1( S_JITTER_VERTICES, D_GLITCH ) );
	DynamicComboRule( Allow1( D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_BAKED_LIGHTING_FROM_LIGHTMAP ) );
	DynamicComboRule( Allow1( S_MODE_DEPTH, D_COMPRESSED_NORMALS_AND_TANGENTS ) );
	DynamicComboRule( Allow1( S_MODE_DEPTH, S_MODE_OUTLINE, S_MODE_TOOLS_WIREFRAME, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_BAKED_LIGHTING_FROM_LIGHTMAP ) );
	DynamicComboRule( Allow1( S_USE_STATUS_EFFECTS_PROXY, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_BAKED_LIGHTING_FROM_LIGHTMAP ) );
	DynamicComboRule( Allow1( D_CS_VERTEX_ANIMATION, D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_BAKED_LIGHTING_FROM_LIGHTMAP ) );
	DynamicComboRule( Allow0( D_OUTPUT_MOTION_VECTORS ) );
	DynamicComboRule( Allow0( D_BAKED_LIGHTING_FROM_VERTEX_STREAM, D_BAKED_LIGHTING_FROM_LIGHTMAP ) );
	DynamicComboRule( Allow0( D_COMPRESSED_NORMALS_AND_TANGENTS, D_CS_VERTEX_ANIMATION ) );
	
	bool g_bPaintVertexColors < UiType(CheckBox); Expression(F_PAINT_VERTEX_COLORS ? 1 : 0); >;
	bool g_bSelfIllum < UiType(CheckBox); Expression(F_SELF_ILLUM ? 1 : 0); >;
	bool g_bTexCoord2ScaleByModel < UiType(CheckBox); Expression(g_nScaleTexCoord2UByModelScaleAxis!=0 || g_nScaleTexCoord2VByModelScaleAxis!=0); >;
	bool g_bTexCoordScaleByModel < UiType(CheckBox); Expression(g_nScaleTexCoordUByModelScaleAxis!=0 || g_nScaleTexCoordVByModelScaleAxis!=0); >;
	bool g_bUseFrontFaceNormalsForBackFaces < UiType(CheckBox); Expression(F_USE_FRONT_FACE_NORMALS_FOR_BACK_FACES ? 1 : 0); >;
	bool g_bVertexColor < UiType(CheckBox); Expression(F_VERTEX_COLOR ? 1 : 0); >;
	float2 g_flAlphaAngleScaleBias1 < UiType(VectorText); Expression((g_flAlphaAnglePower1<0) ? float2(-1,1) : float2(1,0)); >;
	float4x4 g_mAlbedoColorCorrect < Expression(MatrixColorCorrect2(g_vAlbedoContrastSaturationBrightness1,TextureAverageColor(g_tColor))); >;
	float4x4 g_mTextureColorTint < Expression(MatrixColorTint3(SrgbGammaToLinear(g_vColorTint1),.85,g_nTextureColorTintMode1)); >;
	Texture2D g_tColor < Channel(RGB, Box(TextureColor1), Srgb); Channel(A, Box(TextureMetalness1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tColor < Channel(RGB, AlphaWeighted(TextureColor1, TextureTranslucency1), Srgb); Channel(A, PreserveCoverage(TextureTranslucency1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tColor < Channel(RGB, AlphaWeighted(TextureColor1, TextureTranslucency1), Srgb); Channel(A, Box(TextureTranslucency1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	Texture2D g_tGlass < Channel(R, Box(TextureGlassMask1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tMetalness < Channel(R, Box(TextureMetalness1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tNormalRoughness < Channel(RGBA, HemiOctIsoRoughness_RG_B(TextureNormal1, TextureRoughness1), Linear); OutputFormat(BC7); SrgbRead(false); >;
	Texture2D g_tSelfIllumMask < Channel(R, Box(TextureSelfIllumMask1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	Texture2D g_tTintMask < Channel(R, Box(TextureTintMask1), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	float2 g_vTexCoordScaleByModelOrigin < UiType(VectorText); Expression(float2(g_nScaleTexCoordUByModelScaleOrigin/2,1-g_nScaleTexCoordVByModelScaleOrigin/2)); >;
	float4 g_vTexCoordScaleByModelU < UiType(VectorText); Expression(float4((g_nScaleTexCoordUByModelScaleAxis==1) ? 1 : 0,(g_nScaleTexCoordUByModelScaleAxis==2) ? 1 : 0,(g_nScaleTexCoordUByModelScaleAxis==3) ? 1 : 0,(g_nScaleTexCoordUByModelScaleAxis==0) ? 1 : 0)); >;
	float4 g_vTexCoordScaleByModelV < UiType(VectorText); Expression(float4((g_nScaleTexCoordVByModelScaleAxis==1) ? 1 : 0,(g_nScaleTexCoordVByModelScaleAxis==2) ? 1 : 0,(g_nScaleTexCoordVByModelScaleAxis==3) ? 1 : 0,(g_nScaleTexCoordVByModelScaleAxis==0) ? 1 : 0)); >;
	
	// Color
	float g_flAlbedoScrollQuantize1 < UiType(Slider); UiGroup("Color,10 / Uvs,-1"); >;
	float2 g_vAlbedoScrollSpeed1 < Range2(-10, -10, 10, 10); UiType(VectorText); UiGroup("Color,10 / Uvs,-1"); >;
	CreateInputTexture2D(TextureColor1, Srgb, 8, "", "_color", "Color,10", Default4(0.5, 0.5, 0.5, 0));
	CreateInputTexture2D(TextureTintMask1, Linear, 8, "", "_mask", "Color,10", Default4(1, 1, 1, 0));
	bool g_bApplyTintToVertexColors1 < UiType(CheckBox); UiGroup("Color,10"); >;
	bool g_bMaskColorTint1 < Default(1); UiType(CheckBox); UiGroup("Color,10"); >;
	bool g_bMaskVertexColorTint1 < Default(1); UiType(CheckBox); UiGroup("Color,10"); >;
	float g_fVertexColorStrength1 < Default(1); UiType(Slider); UiGroup("Color,10"); >;
	int g_nTextureColorTintMode1 < Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Multiply,1=Preserve Luminance,2=Mod2X"); UiType(Enum); UiGroup("Color,10"); >;
	float3 g_vAlbedoContrastSaturationBrightness1 < Default3(1, 1, 1); Range3(0, 0, 0, 2, 2, 2); Attribute("TextureColor1"); UiType(ColorCorrection); UiGroup("Color,10"); >;
	float3 g_vColorTint1 < Default3(1, 1, 1); UiType(Color); UiGroup("Color,10"); >;
	
	// Glass
	CreateInputTexture2D(TextureGlassMask1, Linear, 8, "", "_mask", "Glass,53", Default4(1, 0, 0, 0));
	float g_flGlassReflectance1 < Default(0.04); UiType(Slider); UiGroup("Glass,53"); >;
	
	// Metalness
	CreateInputTexture2D(TextureMetalness1, Linear, 8, "", "_metal", "Metalness,40", Default4(0, 0, 0, 0));
	
	// Normal and Roughness
	float g_flNormalAndRoughnessScrollQuantize1 < UiType(Slider); UiGroup("Normal and Roughness,30 / UVs,-1"); >;
	float2 g_vNormalAndRoughnessScrollSpeed1 < Range2(-10, -10, 10, 10); UiType(VectorText); UiGroup("Normal and Roughness,30 / UVs,-1"); >;
	CreateInputTexture2D(TextureNormal1, Linear, 8, "NormalizeNormals", "_normal", "Normal and Roughness,30", Default4(0.5, 0.5, 1, 0));
	CreateInputTexture2D(TextureRoughness1, Linear, 8, "Inverse", "_rough", "Normal and Roughness,30", Default4(0.5, 0.5, 0.5, 0));
	
	// Self Illum
	float g_flSelfIllumScrollQuantize1 < UiType(Slider); UiGroup("Self Illum,70 / UVs,-1"); UiVisibility(F_SELF_ILLUM); >;
	float2 g_vSelfIllumScrollSpeed1 < Range2(-10, -10, 10, 10); UiType(VectorText); UiGroup("Self Illum,70 / UVs,-1"); UiVisibility(F_SELF_ILLUM); >;
	CreateInputTexture2D(TextureSelfIllumMask1, Linear, 8, "", "_mask", "Self Illum,70", Default4(0, 0, 0, 0));
	float g_flSelfIllumAlbedoFactor1 < Default(1); UiType(Slider); UiGroup("Self Illum,70"); UiVisibility(F_SELF_ILLUM ? 1 : 0); >;
	float g_flSelfIllumScale1 < Range(0, 10); UiType(Slider); UiGroup("Self Illum,70"); UiVisibility(F_SELF_ILLUM ? 1 : 0); >;
	float3 g_vSelfIllumTint1 < Default3(1, 1, 1); UiType(Color); UiGroup("Self Illum,70"); UiVisibility(F_SELF_ILLUM ? 1 : 0); >;
	
	// Translucency
	CreateInputTexture2D(TextureTranslucency1, Linear, 8, "", "_trans", "Translucency,80", Default4(1, 1, 1, 0));
	float g_flAlphaAnglePower1 < Range(-8, 8); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flAlphaTestReference1 < Default(0.5); Range(0.01, 0.99); UiType(Slider); UiGroup("Translucency,80"); >;
	float g_flOpacityScale1 < Default(1); UiType(Slider); UiGroup("Translucency,80"); >;
	
	// Rendering
	bool g_bHideInMirrors1 < UiType(CheckBox); UiGroup("Rendering,200"); >;
	bool g_bMirrorOnly1 < UiType(CheckBox); UiGroup("Rendering,200"); >;
	
	// Texture Coordinates
	int g_nScaleTexCoordUByModelScaleAxis < Range4(0, 0, 0, 0, 3, 3, 3, 3); UiOptions("0=None,1=X,2=Y,3=Z"); UiType(Enum); UiGroup("Texture Coordinates/Scale/40"); >;
	int g_nScaleTexCoordVByModelScaleAxis < Range4(0, 0, 0, 0, 3, 3, 3, 3); UiOptions("0=None,1=X,2=Y,3=Z"); UiType(Enum); UiGroup("Texture Coordinates/Scale/50"); >;
	int g_nScaleTexCoordUByModelScaleOrigin < Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Left,1=Center,2=Right"); UiType(Enum); UiGroup("Texture Coordinates/Scale/55"); >;
	int g_nScaleTexCoordVByModelScaleOrigin < Default(2); Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Top,1=Center,2=Bottom"); UiType(Enum); UiGroup("Texture Coordinates/Scale/56"); >;
	int g_nScaleTexCoord2UByModelScaleAxis < Range4(0, 0, 0, 0, 3, 3, 3, 3); UiOptions("0=None,1=X,2=Y,3=Z"); UiType(Enum); UiGroup("Texture Coordinates/Scale/60"); >;
	int g_nScaleTexCoord2VByModelScaleAxis < Range4(0, 0, 0, 0, 3, 3, 3, 3); UiOptions("0=None,1=X,2=Y,3=Z"); UiType(Enum); UiGroup("Texture Coordinates/Scale/70"); >;
	int g_nScaleTexCoord2UByModelScaleOrigin < Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Left,1=Center,2=Right"); UiType(Enum); UiGroup("Texture Coordinates/Scale/75"); >;
	int g_nScaleTexCoord2VByModelScaleOrigin < Default(2); Range4(0, 0, 0, 0, 2, 2, 2, 2); UiOptions("0=Top,1=Center,2=Bottom"); UiType(Enum); UiGroup("Texture Coordinates/Scale/76"); >;
	
	#if (S_ALPHA_TEST == 1)
		Texture2D g_tColor < Channel(RGB, AlphaWeighted(TextureColor1, TextureTranslucency1), Srgb); Channel(A, PreserveCoverage(TextureTranslucency1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	#endif
	#if (S_TRANSLUCENT == 1)
		Texture2D g_tColor < Channel(RGB, AlphaWeighted(TextureColor1, TextureTranslucency1), Srgb); Channel(A, Box(TextureTranslucency1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	#endif
	
	// Variant parameters
	Texture2D g_tColor < Channel(RGB, Box(TextureColor1), Srgb); Channel(A, Box(TextureMetalness1), Linear); OutputFormat(BC7); SrgbRead(true); >;
	
	// SPIR-V reflection failed for backend HLSL:
	// Unsupported builtin in HLSL: 5326
	//
	// Re-attempting reflection with the GLSL backend.
	
	// Source 2 Viewer - https://valveresourceformat.github.io
	// SPIR-V source, GLSL reflection with SPIRV-Cross by KhronosGroup
	
	#version 460
	#if defined(GL_AMD_gpu_shader_half_float)
	#extension GL_AMD_gpu_shader_half_float : require
	#elif defined(GL_EXT_shader_explicit_arithmetic_types_float16)
	#extension GL_EXT_shader_explicit_arithmetic_types_float16 : require
	#else
	#error No extension available for FP16.
	#endif
	#extension GL_EXT_shader_16bit_storage : require
	#extension GL_EXT_shader_explicit_arithmetic_types_int16 : require
	#extension GL_EXT_ray_tracing : require
	#extension GL_EXT_nonuniform_qualifier : require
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
	
	struct PackedRtxInstanceData_t_natural
	{
	    uint nSrgbColor;
	    uint nTriangleGeometry;
	    uint nMaterialData;
	    uint nMaterialFlags_nInstanceFlags;
	    float fEmissiveBoost;
	    uint nInstanceFlags;
	    uint _pad1;
	    uint _pad2;
	};
	
	struct _RTX_MATERIAL_DATA_
	{
	    uint g_sAniso;
	    uint g_sAnisoClamp;
	    uint g_sBilinearWrap;
	    uint g_sBilinearClamp;
	    uint g_sBilinearClamp_NoGlobalMipBias;
	    uint g_sTrilinearWrap;
	    uint g_sTrilinearWrap_NoGlobalMipBias;
	    uint g_sTrilinearClamp;
	    uint g_sPointClamp;
	    uint g_sPointWrap;
	    float _g_fl_AutoPad0_;
	    float _g_fl_AutoPad1_;
	    vec4 g_vPixelToProj;
	    mat4 g_mHighPrecisionWorldFromProj;
	    mat4 g_mHighPrecisionWorldFromProjNoJitter;
	    bool g_bPaintVertexColors;
	    bool g_bVertexColor;
	    float _g_fl_AutoPad2_;
	    float _g_fl_AutoPad3_;
	    vec3 g_vJitterFrequenciesA1;
	    float _g_fl_AutoPad4_;
	    vec3 g_vJitterAmplitudesXA1;
	    float _g_fl_AutoPad5_;
	    vec3 g_vJitterAmplitudesYA1;
	    float _g_fl_AutoPad6_;
	    vec3 g_vJitterAmplitudesZA1;
	    float g_flJitterSpeedA1;
	    vec3 g_vJitterFrequenciesB1;
	    float _g_fl_AutoPad7_;
	    vec3 g_vJitterAmplitudesXB1;
	    float _g_fl_AutoPad8_;
	    vec3 g_vJitterAmplitudesYB1;
	    float _g_fl_AutoPad9_;
	    vec3 g_vJitterAmplitudesZB1;
	    float g_flJitterSpeedB1;
	    float g_flJitterQuantizeTime1;
	    float g_flJitterQuantizeDisplacement1;
	    float _g_fl_AutoPad10_;
	    float _g_fl_AutoPad11_;
	    vec3 g_vJitterExpression1;
	    bool g_bUseSecondaryUvForJitterMask1;
	    bool g_bSynchronizeJitter1;
	    uint g_tJitterMask;
	    int g_nScaleTexCoordUByModelScaleAxis;
	    int g_nScaleTexCoordVByModelScaleAxis;
	    bool g_bTexCoordScaleByModel;
	    int g_nScaleTexCoordUByModelScaleOrigin;
	    int g_nScaleTexCoordVByModelScaleOrigin;
	    float _g_fl_AutoPad12_;
	    vec4 g_vTexCoordScaleByModelU;
	    vec4 g_vTexCoordScaleByModelV;
	    vec2 g_vTexCoordScaleByModelOrigin;
	    int g_nScaleTexCoord2UByModelScaleAxis;
	    int g_nScaleTexCoord2VByModelScaleAxis;
	    int g_nScaleTexCoord2UByModelScaleOrigin;
	    int g_nScaleTexCoord2VByModelScaleOrigin;
	    bool g_bTexCoord2ScaleByModel;
	    float _g_fl_AutoPad13_;
	    vec4 g_vTexCoord2ScaleByModelU;
	    vec4 g_vTexCoord2ScaleByModelV;
	    vec2 g_vTexCoord2ScaleByModelOrigin;
	    uint g_tNprOutlineMask;
	    bool g_bUseSecondaryUvForNprOutlineMask1;
	    float g_flOverrideNprOutlineThickness1;
	    bool g_bSynchronizeScroll1;
	    bool g_bOverrideNprOutline;
	    bool g_bHideInMirrors1;
	    bool g_bMirrorOnly1;
	    uint g_tColor;
	    uint g_tTintMask;
	    uint g_tNormalRoughness;
	    uint g_tAmbientOcclusion;
	    uint g_tSelfIllumMask;
	    uint g_tAltColor_Reveal;
	    bool g_bOverrideBloomAmount;
	    bool g_bRenderBackfaces;
	    bool g_bUseFrontFaceNormalsForBackFaces;
	    bool g_bUseSecondaryUvForAmbientOcclusion1;
	    bool g_bAcceptSsao1;
	    float g_flGradientFogAmount1;
	    float g_flCubemapFogAmount1;
	    float g_flVolumeFogAmount1;
	    bool g_bAlwaysHolePunch1;
	    bool g_bCustomHolePunch1;
	    bool g_bNoSpecularAtFullRoughness;
	    float g_flOpacityScale1;
	    float g_flAlphaTestReference1;
	    float g_flAlphaAnglePower1;
	    float _g_fl_AutoPad14_;
	    vec2 g_flAlphaAngleScaleBias1;
	    float g_flAlphaBoostStrength1;
	    float g_flAlphaBoostDistance1;
	    float _g_fl_AutoPad15_;
	    float _g_fl_AutoPad16_;
	    vec3 g_vSelfIllumTint1;
	    float g_flSelfIllumScale1;
	    float g_flSelfIllumAlbedoFactor1;
	    float g_flOverrideBloomAmount1;
	    float _g_fl_AutoPad17_;
	    float _g_fl_AutoPad18_;
	    vec3 g_vSelfIllumFresnelMaskTint1;
	    float _g_fl_AutoPad19_;
	    vec2 g_vSelfIllumFresnelMaskRange1;
	    float g_flSelfIllumFresnelMaskExponent1;
	    bool g_bSelfIllum;
	    float g_flAltTextureAmount1;
	    float g_flAltTextureRevealSoftness1;
	    float g_flVertexAOAmount1;
	    float g_flCloakFactor1;
	    float g_flFullyCloakedRefractFactor1;
	    float _g_fl_AutoPad20_;
	    float _g_fl_AutoPad21_;
	    float _g_fl_AutoPad22_;
	    vec3 g_vAlbedoContrastSaturationBrightness1;
	    float _g_fl_AutoPad23_;
	    vec3 g_vColorTint1;
	    int g_nTextureColorTintMode1;
	    bool g_bMaskColorTint1;
	    bool g_bMaskVertexColorTint1;
	    bool g_bApplyTintToVertexColors1;
	    float g_fVertexColorStrength1;
	    vec2 g_vAlbedoTexcoordScale1;
	    float g_flAlbedoTexcoordRotation1;
	    float _g_fl_AutoPad24_;
	    vec2 g_vAlbedoScrollSpeed1;
	    float g_flAlbedoScrollQuantize1;
	    float _g_fl_AutoPad25_;
	    vec2 g_vAlbedoTexcoordOffset1;
	    float _g_fl_AutoPad26_;
	    float _g_fl_AutoPad27_;
	    mat4 g_mTextureColorTint;
	    mat4 g_mAlbedoColorCorrect;
	    float g_flGlassReflectance1;
	    float g_flGradientFogStrength1;
	    float g_flCubemapFogStrength1;
	    float g_flVolumeFogStrength1;
	    vec2 g_vNormalTexcoordScale1;
	    float g_flNormalTexcoordRotation1;
	    float _g_fl_AutoPad28_;
	    vec2 g_vNormalAndRoughnessScrollSpeed1;
	    float g_flNormalAndRoughnessScrollQuantize1;
	    float _g_fl_AutoPad29_;
	    vec2 g_vNormalTexcoordOffset1;
	    vec2 g_vSelfIllumTexcoordScale1;
	    float g_flSelfIllumTexcoordRotation1;
	    float _g_fl_AutoPad30_;
	    vec2 g_vSelfIllumScrollSpeed1;
	    float g_flSelfIllumScrollQuantize1;
	    float _g_fl_AutoPad31_;
	    vec2 g_vSelfIllumTexcoordOffset1;
	    bool g_bUseSecondaryUvForSelfIllum1;
	    float _g_fl_AutoPad32_;
	    vec2 g_vAmbientOcclusionTexcoordScale1;
	    float g_flAmbientOcclusionTexcoordRotation1;
	    float _g_fl_AutoPad33_;
	    vec2 g_vAmbientOcclusionTexcoordOffset1;
	    float g_flUnlitAdditiveScale1;
	    float g_flIsAdditive;
	    float _g_fl_AutoPad34_;
	    float _g_fl_AutoPad35_;
	};
	
	struct MaterialDataMinimal_t
	{
	    f16vec3 vNormalWs;
	    float16_t flMetalness;
	    f16vec3 vAlbedo;
	    float16_t flRoughness;
	    f16vec3 vEmissive;
	    float16_t flReflectance;
	    uint nMaterialTypeAndFlags;
	    f16vec4 vMaterialBits;
	};
	
	struct Payload_t
	{
	    vec3 vSmoothPositionWs;
	    vec3 vFaceNormalWs;
	    vec3 vInterpolatedNormalWs;
	    float flHitT;
	    float flOpacityRng;
	    int nInstance;
	    bool bFlippedNormal;
	    MaterialDataMinimal_t material;
	};
	
	struct VS_INPUT
	{
	    vec3 vPositionOs;
	    vec2 vTexCoord;
	    vec4 vVertexColor;
	    vec3 vNormalOs;
	    vec4 vTangentUOs_flTangentVSign;
	    uvec4 vBlendIndices;
	    uint nInstanceIdx;
	};
	
	struct _Array_natural_vector_int_4_8
	{
	    ivec4 data[8];
	};
	
	struct GeometryInfo_t_natural
	{
	    ivec4 m_nVertexAndIndexBuffers;
	    ivec4 m_nBufferBindOffsetBytes;
	    ivec4 m_nBufferStrideInBytes;
	    ivec4 m_vNormalFieldInfo;
	    ivec4 m_vTangentFieldInfo;
	    _Array_natural_vector_int_4_8 m_vTexCoordFieldInfo;
	    _Array_natural_vector_int_4_8 m_vColorFieldInfo;
	};
	
	struct BuiltInTriangleIntersectionAttributes
	{
	    vec2 barycentrics;
	};
	
	vec2 _747;
	
	struct PayloadShadow_t
	{
	    float m_flVisibility;
	};
	
	layout(set = 3, binding = 35, std430) readonly buffer StructuredBuffer
	{
	    PackedRtxInstanceData_t_natural _member0[];
	} g_instanceBuffer;
	
	layout(set = 3, binding = 34, std430) readonly buffer g_MaterialData
	{
	    uint _member0[];
	} g_MaterialData_1;
	
	layout(set = 3, binding = 34, std430) readonly buffer g_MaterialData_2
	{
	    float _member0[];
	} g_MaterialData_3;
	
	layout(set = 3, binding = 34, std430) readonly buffer g_MaterialData_4
	{
	    int _member0[];
	} g_MaterialData_5;
	
	layout(set = 3, binding = 34, std430) readonly buffer g_MaterialData_6
	{
	    int _member0[];
	} g_MaterialData_7;
	
	layout(set = 3, binding = 31, std430) readonly buffer g_Geometries
	{
	    GeometryInfo_t_natural _member0[];
	} g_Geometries_1;
	
	layout(set = 3, binding = 33, std430) readonly buffer g_Indices
	{
	    uint _member0[];
	} g_Indices_1[];
	
	layout(set = 3, binding = 32, std430) readonly buffer g_Vertices
	{
	    float _member0[];
	} g_Vertices_1[];
	
	layout(set = 3, binding = 32, std430) readonly buffer g_Vertices_2
	{
	    uint _member0[];
	} g_Vertices_3[];
	
	struct SLANG_ParameterGroup_PerViewConstantBuffer_t_natural
	{
	    mat4 g_matWorldToProjection;
	    mat4 g_matProjectionToWorld;
	    mat4 g_matWorldToView;
	    mat4 g_matViewToProjection;
	    vec4 g_vInvProjLowerRight2x2;
	    vec4 g_vClipPlane0;
	    float g_flToneMapScalarLinear;
	    float g_flInvToneMapScalarLinear;
	    float g_flRealTime;
	    float g_flGameTime;
	    vec2 g_vViewportToGBufferRatio;
	    float g_fInvViewportZRange;
	    float g_fMinViewportZScaled;
	    vec2 g_vViewportOffset;
	    vec2 g_vViewportSize;
	    vec2 g_vInvViewportSize;
	    vec2 g_vRenderTargetSize;
	    vec4 g_vInvGBufferSize;
	    float g_flViewportMinZ;
	    float g_flViewportMaxZ;
	    float g_flNearPlane;
	    float g_flFarPlane;
	    vec4 g_vWorldToCameraOffset;
	    vec4 g_vCameraAngles;
	    vec3 g_vCameraPositionWs;
	    float _PerViewPad0;
	    vec3 g_vCameraUpDirWs;
	    float _PerViewPad1;
	    vec3 g_vCameraDirWs;
	    float g_flInvMSAASampleCount;
	    vec3 g_vDepthPsToVsConversion;
	    int g_nMSAASampleCount;
	    vec2 g_vMorphTextureAtlasSize;
	    uint g_tCompositeMorphAtlasTextureIndex;
	    float _PerViewPad4;
	    vec3 g_vFogColor;
	    float g_flNegFogStartOverFogRange;
	    float g_flInvFogRange;
	    float g_flFogMaxDensity;
	    float g_flFogExponent;
	    float g_flFogBlendToBackground;
	    vec4 g_vFrameBufferCopyInvSizeAndUvScale;
	    vec4 g_vPrevWorldToCameraOffset;
	    mat4 g_matPrevWorldToProjection;
	    vec4 g_vWireframeColor;
	};
	
	layout(set = 5) uniform SLANG_ParameterGroup_PerViewConstantBuffer_t_natural PerViewConstantBuffer_t;
	
	layout(location = 0) rayPayloadInEXT Payload_t payload;
	hitAttributeEXT BuiltInTriangleIntersectionAttributes attrs;
	layout(set = 4, binding = 46) uniform texture2D g_bindless_Texture2D_float4[65536];
	layout(set = 4, binding = 29) uniform sampler g_bindless_Sampler[2048];
	
	void main()
	{
	    uint _781 = g_instanceBuffer._member0[uint(gl_InstanceID)].nMaterialData;
	    _RTX_MATERIAL_DATA_ _2128 = _RTX_MATERIAL_DATA_(g_MaterialData_1._member0[_781 / 4u], g_MaterialData_1._member0[(_781 + 4u) / 4u], g_MaterialData_1._member0[(_781 + 8u) / 4u], g_MaterialData_1._member0[(_781 + 12u) / 4u], g_MaterialData_1._member0[(_781 + 16u) / 4u], g_MaterialData_1._member0[(_781 + 20u) / 4u], g_MaterialData_1._member0[(_781 + 24u) / 4u], g_MaterialData_1._member0[(_781 + 28u) / 4u], g_MaterialData_1._member0[(_781 + 32u) / 4u], g_MaterialData_1._member0[(_781 + 36u) / 4u], g_MaterialData_3._member0[(_781 + 40u) / 4u], g_MaterialData_3._member0[(_781 + 44u) / 4u], vec4(g_MaterialData_3._member0[(_781 + 48u) / 4u], g_MaterialData_3._member0[(_781 + 52u) / 4u], g_MaterialData_3._member0[(_781 + 56u) / 4u], g_MaterialData_3._member0[(_781 + 60u) / 4u]), mat4(vec4(g_MaterialData_3._member0[(_781 + 64u) / 4u], g_MaterialData_3._member0[(_781 + 80u) / 4u], g_MaterialData_3._member0[(_781 + 96u) / 4u], g_MaterialData_3._member0[(_781 + 112u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 68u) / 4u], g_MaterialData_3._member0[(_781 + 84u) / 4u], g_MaterialData_3._member0[(_781 + 100u) / 4u], g_MaterialData_3._member0[(_781 + 116u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 72u) / 4u], g_MaterialData_3._member0[(_781 + 88u) / 4u], g_MaterialData_3._member0[(_781 + 104u) / 4u], g_MaterialData_3._member0[(_781 + 120u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 76u) / 4u], g_MaterialData_3._member0[(_781 + 92u) / 4u], g_MaterialData_3._member0[(_781 + 108u) / 4u], g_MaterialData_3._member0[(_781 + 124u) / 4u])), mat4(vec4(g_MaterialData_3._member0[(_781 + 128u) / 4u], g_MaterialData_3._member0[(_781 + 144u) / 4u], g_MaterialData_3._member0[(_781 + 160u) / 4u], g_MaterialData_3._member0[(_781 + 176u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 132u) / 4u], g_MaterialData_3._member0[(_781 + 148u) / 4u], g_MaterialData_3._member0[(_781 + 164u) / 4u], g_MaterialData_3._member0[(_781 + 180u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 136u) / 4u], g_MaterialData_3._member0[(_781 + 152u) / 4u], g_MaterialData_3._member0[(_781 + 168u) / 4u], g_MaterialData_3._member0[(_781 + 184u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 140u) / 4u], g_MaterialData_3._member0[(_781 + 156u) / 4u], g_MaterialData_3._member0[(_781 + 172u) / 4u], g_MaterialData_3._member0[(_781 + 188u) / 4u])), g_MaterialData_5._member0[(_781 + 192u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 196u) / 4u] != 0, g_MaterialData_3._member0[(_781 + 200u) / 4u], g_MaterialData_3._member0[(_781 + 204u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 208u) / 4u], g_MaterialData_3._member0[(_781 + 212u) / 4u], g_MaterialData_3._member0[(_781 + 216u) / 4u]), g_MaterialData_3._member0[(_781 + 220u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 224u) / 4u], g_MaterialData_3._member0[(_781 + 228u) / 4u], g_MaterialData_3._member0[(_781 + 232u) / 4u]), g_MaterialData_3._member0[(_781 + 236u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 240u) / 4u], g_MaterialData_3._member0[(_781 + 244u) / 4u], g_MaterialData_3._member0[(_781 + 248u) / 4u]), g_MaterialData_3._member0[(_781 + 252u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 256u) / 4u], g_MaterialData_3._member0[(_781 + 260u) / 4u], g_MaterialData_3._member0[(_781 + 264u) / 4u]), g_MaterialData_3._member0[(_781 + 268u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 272u) / 4u], g_MaterialData_3._member0[(_781 + 276u) / 4u], g_MaterialData_3._member0[(_781 + 280u) / 4u]), g_MaterialData_3._member0[(_781 + 284u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 288u) / 4u], g_MaterialData_3._member0[(_781 + 292u) / 4u], g_MaterialData_3._member0[(_781 + 296u) / 4u]), g_MaterialData_3._member0[(_781 + 300u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 304u) / 4u], g_MaterialData_3._member0[(_781 + 308u) / 4u], g_MaterialData_3._member0[(_781 + 312u) / 4u]), g_MaterialData_3._member0[(_781 + 316u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 320u) / 4u], g_MaterialData_3._member0[(_781 + 324u) / 4u], g_MaterialData_3._member0[(_781 + 328u) / 4u]), g_MaterialData_3._member0[(_781 + 332u) / 4u], g_MaterialData_3._member0[(_781 + 336u) / 4u], g_MaterialData_3._member0[(_781 + 340u) / 4u], g_MaterialData_3._member0[(_781 + 344u) / 4u], g_MaterialData_3._member0[(_781 + 348u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 352u) / 4u], g_MaterialData_3._member0[(_781 + 356u) / 4u], g_MaterialData_3._member0[(_781 + 360u) / 4u]), g_MaterialData_5._member0[(_781 + 364u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 368u) / 4u] != 0, g_MaterialData_1._member0[(_781 + 372u) / 4u], g_MaterialData_7._member0[(_781 + 376u) / 4u], g_MaterialData_7._member0[(_781 + 380u) / 4u], g_MaterialData_5._member0[(_781 + 384u) / 4u] != 0, g_MaterialData_7._member0[(_781 + 388u) / 4u], g_MaterialData_7._member0[(_781 + 392u) / 4u], g_MaterialData_3._member0[(_781 + 396u) / 4u], vec4(g_MaterialData_3._member0[(_781 + 400u) / 4u], g_MaterialData_3._member0[(_781 + 404u) / 4u], g_MaterialData_3._member0[(_781 + 408u) / 4u], g_MaterialData_3._member0[(_781 + 412u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 416u) / 4u], g_MaterialData_3._member0[(_781 + 420u) / 4u], g_MaterialData_3._member0[(_781 + 424u) / 4u], g_MaterialData_3._member0[(_781 + 428u) / 4u]), vec2(g_MaterialData_3._member0[(_781 + 432u) / 4u], g_MaterialData_3._member0[(_781 + 436u) / 4u]), g_MaterialData_7._member0[(_781 + 440u) / 4u], g_MaterialData_7._member0[(_781 + 444u) / 4u], g_MaterialData_7._member0[(_781 + 448u) / 4u], g_MaterialData_7._member0[(_781 + 452u) / 4u], g_MaterialData_5._member0[(_781 + 456u) / 4u] != 0, g_MaterialData_3._member0[(_781 + 460u) / 4u], vec4(g_MaterialData_3._member0[(_781 + 464u) / 4u], g_MaterialData_3._member0[(_781 + 468u) / 4u], g_MaterialData_3._member0[(_781 + 472u) / 4u], g_MaterialData_3._member0[(_781 + 476u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 480u) / 4u], g_MaterialData_3._member0[(_781 + 484u) / 4u], g_MaterialData_3._member0[(_781 + 488u) / 4u], g_MaterialData_3._member0[(_781 + 492u) / 4u]), vec2(g_MaterialData_3._member0[(_781 + 496u) / 4u], g_MaterialData_3._member0[(_781 + 500u) / 4u]), g_MaterialData_1._member0[(_781 + 504u) / 4u], g_MaterialData_5._member0[(_781 + 508u) / 4u] != 0, g_MaterialData_3._member0[(_781 + 512u) / 4u], g_MaterialData_5._member0[(_781 + 516u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 520u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 524u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 528u) / 4u] != 0, g_MaterialData_1._member0[(_781 + 532u) / 4u], g_MaterialData_1._member0[(_781 + 536u) / 4u], g_MaterialData_1._member0[(_781 + 540u) / 4u], g_MaterialData_1._member0[(_781 + 544u) / 4u], g_MaterialData_1._member0[(_781 + 548u) / 4u], g_MaterialData_1._member0[(_781 + 552u) / 4u], g_MaterialData_5._member0[(_781 + 556u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 560u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 564u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 568u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 572u) / 4u] != 0, g_MaterialData_3._member0[(_781 + 576u) / 4u], g_MaterialData_3._member0[(_781 + 580u) / 4u], g_MaterialData_3._member0[(_781 + 584u) / 4u], g_MaterialData_5._member0[(_781 + 588u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 592u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 596u) / 4u] != 0, g_MaterialData_3._member0[(_781 + 600u) / 4u], g_MaterialData_3._member0[(_781 + 604u) / 4u], g_MaterialData_3._member0[(_781 + 608u) / 4u], g_MaterialData_3._member0[(_781 + 612u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 616u) / 4u], g_MaterialData_3._member0[(_781 + 620u) / 4u]), g_MaterialData_3._member0[(_781 + 624u) / 4u], g_MaterialData_3._member0[(_781 + 628u) / 4u], g_MaterialData_3._member0[(_781 + 632u) / 4u], g_MaterialData_3._member0[(_781 + 636u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 640u) / 4u], g_MaterialData_3._member0[(_781 + 644u) / 4u], g_MaterialData_3._member0[(_781 + 648u) / 4u]), g_MaterialData_3._member0[(_781 + 652u) / 4u], g_MaterialData_3._member0[(_781 + 656u) / 4u], g_MaterialData_3._member0[(_781 + 660u) / 4u], g_MaterialData_3._member0[(_781 + 664u) / 4u], g_MaterialData_3._member0[(_781 + 668u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 672u) / 4u], g_MaterialData_3._member0[(_781 + 676u) / 4u], g_MaterialData_3._member0[(_781 + 680u) / 4u]), g_MaterialData_3._member0[(_781 + 684u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 688u) / 4u], g_MaterialData_3._member0[(_781 + 692u) / 4u]), g_MaterialData_3._member0[(_781 + 696u) / 4u], g_MaterialData_5._member0[(_781 + 700u) / 4u] != 0, g_MaterialData_3._member0[(_781 + 704u) / 4u], g_MaterialData_3._member0[(_781 + 708u) / 4u], g_MaterialData_3._member0[(_781 + 712u) / 4u], g_MaterialData_3._member0[(_781 + 716u) / 4u], g_MaterialData_3._member0[(_781 + 720u) / 4u], g_MaterialData_3._member0[(_781 + 724u) / 4u], g_MaterialData_3._member0[(_781 + 728u) / 4u], g_MaterialData_3._member0[(_781 + 732u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 736u) / 4u], g_MaterialData_3._member0[(_781 + 740u) / 4u], g_MaterialData_3._member0[(_781 + 744u) / 4u]), g_MaterialData_3._member0[(_781 + 748u) / 4u], vec3(g_MaterialData_3._member0[(_781 + 752u) / 4u], g_MaterialData_3._member0[(_781 + 756u) / 4u], g_MaterialData_3._member0[(_781 + 760u) / 4u]), g_MaterialData_7._member0[(_781 + 764u) / 4u], g_MaterialData_5._member0[(_781 + 768u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 772u) / 4u] != 0, g_MaterialData_5._member0[(_781 + 776u) / 4u] != 0, g_MaterialData_3._member0[(_781 + 780u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 784u) / 4u], g_MaterialData_3._member0[(_781 + 788u) / 4u]), g_MaterialData_3._member0[(_781 + 792u) / 4u], g_MaterialData_3._member0[(_781 + 796u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 800u) / 4u], g_MaterialData_3._member0[(_781 + 804u) / 4u]), g_MaterialData_3._member0[(_781 + 808u) / 4u], g_MaterialData_3._member0[(_781 + 812u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 816u) / 4u], g_MaterialData_3._member0[(_781 + 820u) / 4u]), g_MaterialData_3._member0[(_781 + 824u) / 4u], g_MaterialData_3._member0[(_781 + 828u) / 4u], mat4(vec4(g_MaterialData_3._member0[(_781 + 832u) / 4u], g_MaterialData_3._member0[(_781 + 848u) / 4u], g_MaterialData_3._member0[(_781 + 864u) / 4u], g_MaterialData_3._member0[(_781 + 880u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 836u) / 4u], g_MaterialData_3._member0[(_781 + 852u) / 4u], g_MaterialData_3._member0[(_781 + 868u) / 4u], g_MaterialData_3._member0[(_781 + 884u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 840u) / 4u], g_MaterialData_3._member0[(_781 + 856u) / 4u], g_MaterialData_3._member0[(_781 + 872u) / 4u], g_MaterialData_3._member0[(_781 + 888u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 844u) / 4u], g_MaterialData_3._member0[(_781 + 860u) / 4u], g_MaterialData_3._member0[(_781 + 876u) / 4u], g_MaterialData_3._member0[(_781 + 892u) / 4u])), mat4(vec4(g_MaterialData_3._member0[(_781 + 896u) / 4u], g_MaterialData_3._member0[(_781 + 912u) / 4u], g_MaterialData_3._member0[(_781 + 928u) / 4u], g_MaterialData_3._member0[(_781 + 944u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 900u) / 4u], g_MaterialData_3._member0[(_781 + 916u) / 4u], g_MaterialData_3._member0[(_781 + 932u) / 4u], g_MaterialData_3._member0[(_781 + 948u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 904u) / 4u], g_MaterialData_3._member0[(_781 + 920u) / 4u], g_MaterialData_3._member0[(_781 + 936u) / 4u], g_MaterialData_3._member0[(_781 + 952u) / 4u]), vec4(g_MaterialData_3._member0[(_781 + 908u) / 4u], g_MaterialData_3._member0[(_781 + 924u) / 4u], g_MaterialData_3._member0[(_781 + 940u) / 4u], g_MaterialData_3._member0[(_781 + 956u) / 4u])), g_MaterialData_3._member0[(_781 + 960u) / 4u], g_MaterialData_3._member0[(_781 + 964u) / 4u], g_MaterialData_3._member0[(_781 + 968u) / 4u], g_MaterialData_3._member0[(_781 + 972u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 976u) / 4u], g_MaterialData_3._member0[(_781 + 980u) / 4u]), g_MaterialData_3._member0[(_781 + 984u) / 4u], g_MaterialData_3._member0[(_781 + 988u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 992u) / 4u], g_MaterialData_3._member0[(_781 + 996u) / 4u]), g_MaterialData_3._member0[(_781 + 1000u) / 4u], g_MaterialData_3._member0[(_781 + 1004u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 1008u) / 4u], g_MaterialData_3._member0[(_781 + 1012u) / 4u]), vec2(g_MaterialData_3._member0[(_781 + 1016u) / 4u], g_MaterialData_3._member0[(_781 + 1020u) / 4u]), g_MaterialData_3._member0[(_781 + 1024u) / 4u], g_MaterialData_3._member0[(_781 + 1028u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 1032u) / 4u], g_MaterialData_3._member0[(_781 + 1036u) / 4u]), g_MaterialData_3._member0[(_781 + 1040u) / 4u], g_MaterialData_3._member0[(_781 + 1044u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 1048u) / 4u], g_MaterialData_3._member0[(_781 + 1052u) / 4u]), g_MaterialData_5._member0[(_781 + 1056u) / 4u] != 0, g_MaterialData_3._member0[(_781 + 1060u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 1064u) / 4u], g_MaterialData_3._member0[(_781 + 1068u) / 4u]), g_MaterialData_3._member0[(_781 + 1072u) / 4u], g_MaterialData_3._member0[(_781 + 1076u) / 4u], vec2(g_MaterialData_3._member0[(_781 + 1080u) / 4u], g_MaterialData_3._member0[(_781 + 1084u) / 4u]), g_MaterialData_3._member0[(_781 + 1088u) / 4u], g_MaterialData_3._member0[(_781 + 1092u) / 4u], g_MaterialData_3._member0[(_781 + 1096u) / 4u], g_MaterialData_3._member0[(_781 + 1100u) / 4u]);
	    _RTX_MATERIAL_DATA_ _g_rtx_material_data_ = _2128;
	    uint _782 = g_instanceBuffer._member0[uint(payload.nInstance)].nMaterialFlags_nInstanceFlags;
	    bool _770;
	    vec3 _771;
	    vec3 _772;
	    vec3 _773;
	    vec3 _774;
	    float _775;
	    vec3 _776;
	    vec2 _777;
	    float _778;
	    float _779;
	    vec3 _780;
	    SPIRV_CROSS_BRANCH
	    if (!((int((_782 >> uint(16)) & 65535u) & 4) != 0))
	    {
	        uvec3 _930;
	        do
	        {
	            if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferStrideInBytes.w == 4)
	            {
	                uint _2189 = (12u * uint(gl_PrimitiveID)) + uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferBindOffsetBytes.w);
	                _930 = uvec3(g_Indices_1[nonuniformEXT(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers.w)]._member0[_2189 / 4u], g_Indices_1[nonuniformEXT(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers.w)]._member0[(_2189 + 4u) / 4u], g_Indices_1[nonuniformEXT(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers.w)]._member0[(_2189 + 8u) / 4u]);
	                break;
	            }
	            else
	            {
	                uint _2168 = (6u * uint(gl_PrimitiveID)) + uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferBindOffsetBytes.w);
	                uint _2169 = _2168 & 4294967292u;
	                uint _58 = _2169 / 4u;
	                uint _61 = (_2169 + 4u) / 4u;
	                uint _2173 = (g_Indices_1[nonuniformEXT(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers.w)]._member0[_58] & 4294901760u) >> uint(16);
	                uint _2174 = g_Indices_1[nonuniformEXT(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers.w)]._member0[_61] & 65535u;
	                uvec3 _931;
	                if (_2168 == _2169)
	                {
	                    _931 = uvec3(g_Indices_1[nonuniformEXT(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers.w)]._member0[_58] & 65535u, _2173, _2174);
	                }
	                else
	                {
	                    _931 = uvec3(_2173, _2174, (g_Indices_1[nonuniformEXT(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers.w)]._member0[_61] & 4294901760u) >> uint(16));
	                }
	                _930 = _931;
	                break;
	            }
	            break;
	        } while(false);
	        uint _74 = uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers.x);
	        uvec3 _2210 = (uvec3(uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferStrideInBytes.x)) * _930) + uvec3(uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferBindOffsetBytes.x));
	        vec3 _932[3];
	        uint _2212 = _2210.x;
	        _932[0] = vec3(g_Vertices_1[nonuniformEXT(_74)]._member0[_2212 / 4u], g_Vertices_1[nonuniformEXT(_74)]._member0[(_2212 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_74)]._member0[(_2212 + 8u) / 4u]);
	        uint _2217 = _2210.y;
	        _932[1] = vec3(g_Vertices_1[nonuniformEXT(_74)]._member0[_2217 / 4u], g_Vertices_1[nonuniformEXT(_74)]._member0[(_2217 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_74)]._member0[(_2217 + 8u) / 4u]);
	        uint _2222 = _2210.z;
	        _932[2] = vec3(g_Vertices_1[nonuniformEXT(_74)]._member0[_2222 / 4u], g_Vertices_1[nonuniformEXT(_74)]._member0[(_2222 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_74)]._member0[(_2222 + 8u) / 4u]);
	        int _933 = 0;
	        VS_INPUT _939[3];
	        for (;;)
	        {
	            if (!(_933 < 3))
	            {
	                break;
	            }
	            _939[_933].vPositionOs = _932[_933];
	            _933++;
	            continue;
	        }
	        vec2 _934[3];
	        _934[0] = vec2(0.0);
	        _934[1] = vec2(0.0);
	        _934[2] = vec2(0.0);
	        if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTexCoordFieldInfo.data[0].y != 0)
	        {
	            ivec4 _929 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers;
	            uint _103 = uint(_929[g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTexCoordFieldInfo.data[0].z]);
	            uint _2264 = uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTexCoordFieldInfo.data[0].z);
	            ivec4 _927 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferStrideInBytes;
	            ivec4 _928 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferBindOffsetBytes;
	            uvec3 _2280 = (uvec3(uint(_927[_2264])) * _930) + uvec3(uint(_928[_2264]) + uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTexCoordFieldInfo.data[0].x));
	            if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTexCoordFieldInfo.data[0].y == 16)
	            {
	                uint _2394 = _2280.x;
	                _934[0] = vec2(g_Vertices_1[nonuniformEXT(_103)]._member0[_2394 / 4u], g_Vertices_1[nonuniformEXT(_103)]._member0[(_2394 + 4u) / 4u]);
	                uint _2397 = _2280.y;
	                _934[1] = vec2(g_Vertices_1[nonuniformEXT(_103)]._member0[_2397 / 4u], g_Vertices_1[nonuniformEXT(_103)]._member0[(_2397 + 4u) / 4u]);
	                uint _2400 = _2280.z;
	                _934[2] = vec2(g_Vertices_1[nonuniformEXT(_103)]._member0[_2400 / 4u], g_Vertices_1[nonuniformEXT(_103)]._member0[(_2400 + 4u) / 4u]);
	            }
	            else
	            {
	                if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTexCoordFieldInfo.data[0].y == 34)
	                {
	                    uint _115 = _2280.x / 4u;
	                    _934[0] = vec2(uint16BitsToFloat16(u16vec2(uvec2(g_Vertices_3[nonuniformEXT(_103)]._member0[_115], g_Vertices_3[nonuniformEXT(_103)]._member0[_115] >> uint(16)) & uvec2(65535u))));
	                    uint _118 = _2280.y / 4u;
	                    _934[1] = vec2(uint16BitsToFloat16(u16vec2(uvec2(g_Vertices_3[nonuniformEXT(_103)]._member0[_118], g_Vertices_3[nonuniformEXT(_103)]._member0[_118] >> uint(16)) & uvec2(65535u))));
	                    uint _121 = _2280.z / 4u;
	                    _934[2] = vec2(uint16BitsToFloat16(u16vec2(uvec2(g_Vertices_3[nonuniformEXT(_103)]._member0[_121], g_Vertices_3[nonuniformEXT(_103)]._member0[_121] >> uint(16)) & uvec2(65535u))));
	                }
	                else
	                {
	                    if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTexCoordFieldInfo.data[0].y == 37)
	                    {
	                        uint _105 = _2280.x / 4u;
	                        uint _2293 = g_Vertices_3[nonuniformEXT(_103)]._member0[_105] & 65535u;
	                        int _926;
	                        if (_2293 > 32767u)
	                        {
	                            _926 = int(4294901760u | _2293);
	                        }
	                        else
	                        {
	                            _926 = int(_2293);
	                        }
	                        uint _2306 = (g_Vertices_3[nonuniformEXT(_103)]._member0[_105] & 4294901760u) >> uint(16);
	                        int _925;
	                        if (_2306 > 32767u)
	                        {
	                            _925 = int(4294901760u | _2306);
	                        }
	                        else
	                        {
	                            _925 = int(_2306);
	                        }
	                        _934[0] = vec2(max(float(_926) * 3.0518509447574615478515625e-05, -1.0), max(float(_925) * 3.0518509447574615478515625e-05, -1.0));
	                        uint _108 = _2280.y / 4u;
	                        uint _2320 = g_Vertices_3[nonuniformEXT(_103)]._member0[_108] & 65535u;
	                        int _924;
	                        if (_2320 > 32767u)
	                        {
	                            _924 = int(4294901760u | _2320);
	                        }
	                        else
	                        {
	                            _924 = int(_2320);
	                        }
	                        uint _2333 = (g_Vertices_3[nonuniformEXT(_103)]._member0[_108] & 4294901760u) >> uint(16);
	                        int _923;
	                        if (_2333 > 32767u)
	                        {
	                            _923 = int(4294901760u | _2333);
	                        }
	                        else
	                        {
	                            _923 = int(_2333);
	                        }
	                        _934[1] = vec2(max(float(_924) * 3.0518509447574615478515625e-05, -1.0), max(float(_923) * 3.0518509447574615478515625e-05, -1.0));
	                        uint _111 = _2280.z / 4u;
	                        uint _2347 = g_Vertices_3[nonuniformEXT(_103)]._member0[_111] & 65535u;
	                        int _922;
	                        if (_2347 > 32767u)
	                        {
	                            _922 = int(4294901760u | _2347);
	                        }
	                        else
	                        {
	                            _922 = int(_2347);
	                        }
	                        uint _2360 = (g_Vertices_3[nonuniformEXT(_103)]._member0[_111] & 4294901760u) >> uint(16);
	                        int _921;
	                        if (_2360 > 32767u)
	                        {
	                            _921 = int(4294901760u | _2360);
	                        }
	                        else
	                        {
	                            _921 = int(_2360);
	                        }
	                        _934[2] = vec2(max(float(_922) * 3.0518509447574615478515625e-05, -1.0), max(float(_921) * 3.0518509447574615478515625e-05, -1.0));
	                    }
	                }
	            }
	        }
	        _933 = 0;
	        for (;;)
	        {
	            if (!(_933 < 3))
	            {
	                break;
	            }
	            _939[_933].vTexCoord = _934[_933];
	            _933++;
	            continue;
	        }
	        vec3 _935[3];
	        vec4 _936[3];
	        do
	        {
	            if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vNormalFieldInfo.y != 0)
	            {
	                ivec4 _907 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers;
	                uint _143 = uint(_907[g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vNormalFieldInfo.z]);
	                uint _2444 = uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vNormalFieldInfo.z);
	                ivec4 _905 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferStrideInBytes;
	                ivec4 _906 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferBindOffsetBytes;
	                uvec3 _2460 = (uvec3(uint(_905[_2444])) * _930) + uvec3(uint(_906[_2444]) + uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vNormalFieldInfo.x));
	                if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vNormalFieldInfo.y == 6)
	                {
	                    uint _2961 = _2460.x;
	                    _935[0] = vec3(g_Vertices_1[nonuniformEXT(_143)]._member0[_2961 / 4u], g_Vertices_1[nonuniformEXT(_143)]._member0[(_2961 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_143)]._member0[(_2961 + 8u) / 4u]);
	                    uint _2966 = _2460.y;
	                    _935[1] = vec3(g_Vertices_1[nonuniformEXT(_143)]._member0[_2966 / 4u], g_Vertices_1[nonuniformEXT(_143)]._member0[(_2966 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_143)]._member0[(_2966 + 8u) / 4u]);
	                    uint _2971 = _2460.z;
	                    _935[2] = vec3(g_Vertices_1[nonuniformEXT(_143)]._member0[_2971 / 4u], g_Vertices_1[nonuniformEXT(_143)]._member0[(_2971 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_143)]._member0[(_2971 + 8u) / 4u]);
	                }
	                else
	                {
	                    if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vNormalFieldInfo.y == 17)
	                    {
	                        uint _2715 = _2460.x;
	                        uvec2 _2717 = uvec2(g_Vertices_3[nonuniformEXT(_143)]._member0[_2715 / 4u], g_Vertices_3[nonuniformEXT(_143)]._member0[(_2715 + 4u) / 4u]);
	                        uint _2718 = _2460.y;
	                        uvec2 _765 = uvec2(g_Vertices_3[nonuniformEXT(_143)]._member0[_2718 / 4u], g_Vertices_3[nonuniformEXT(_143)]._member0[(_2718 + 4u) / 4u]);
	                        uint _2721 = _2460.z;
	                        uvec2 _764 = uvec2(g_Vertices_3[nonuniformEXT(_143)]._member0[_2721 / 4u], g_Vertices_3[nonuniformEXT(_143)]._member0[(_2721 + 4u) / 4u]);
	                        uint _2727 = _2717.x;
	                        uint _2735 = _2717.y;
	                        vec2 _2745 = ((vec2(float(_2727 & 65535u), float((_2727 >> 16u) & 65535u)) * vec2(1.525902189314365386962890625e-05)) * 2.0) - vec2(1.0);
	                        float _2746 = _2745.x;
	                        float _2751 = (1.0 - abs(_2746)) - abs(_2745.y);
	                        vec3 _2752 = vec3(_2746, _2745.y, _2751);
	                        float _2754 = saturate(-_2751);
	                        vec2 _2760 = _2745 + mix(vec2(_2754), vec2(-_2754), greaterThanEqual(_2745, vec2(0.0)));
	                        _2752.x = _2760.x;
	                        _2752.y = _2760.y;
	                        vec3 _909 = normalize(_2752);
	                        vec2 _2767 = ((vec2(float((_2735 >> uint(1)) & 32767u), float((_2735 >> 16u) & 32767u)) * vec2(3.0518509447574615478515625e-05)) * 2.0) - vec2(1.0);
	                        float _2768 = _2767.x;
	                        float _2773 = (1.0 - abs(_2768)) - abs(_2767.y);
	                        vec3 _2774 = vec3(_2768, _2767.y, _2773);
	                        float _2776 = saturate(-_2773);
	                        vec2 _2782 = _2767 + mix(vec2(_2776), vec2(-_2776), greaterThanEqual(_2767, vec2(0.0)));
	                        _2774.x = _2782.x;
	                        _2774.y = _2782.y;
	                        vec3 _908 = normalize(_2774);
	                        float _895;
	                        if ((_2735 & 1u) != 0u)
	                        {
	                            _895 = 1.0;
	                        }
	                        else
	                        {
	                            _895 = -1.0;
	                        }
	                        _935[0] = _909;
	                        _936[0].w = _895;
	                        _936[0].x = _908.x;
	                        _936[0].y = _908.y;
	                        _936[0].z = _908.z;
	                        vec2 _2824 = ((vec2(float(_765.x & 65535u), float((_765.x >> 16u) & 65535u)) * vec2(1.525902189314365386962890625e-05)) * 2.0) - vec2(1.0);
	                        float _2825 = _2824.x;
	                        float _2830 = (1.0 - abs(_2825)) - abs(_2824.y);
	                        vec3 _2831 = vec3(_2825, _2824.y, _2830);
	                        float _2833 = saturate(-_2830);
	                        vec2 _2839 = _2824 + mix(vec2(_2833), vec2(-_2833), greaterThanEqual(_2824, vec2(0.0)));
	                        _2831.x = _2839.x;
	                        _2831.y = _2839.y;
	                        vec3 _911 = normalize(_2831);
	                        vec2 _2846 = ((vec2(float((_765.y >> uint(1)) & 32767u), float((_765.y >> 16u) & 32767u)) * vec2(3.0518509447574615478515625e-05)) * 2.0) - vec2(1.0);
	                        float _2847 = _2846.x;
	                        float _2852 = (1.0 - abs(_2847)) - abs(_2846.y);
	                        vec3 _2853 = vec3(_2847, _2846.y, _2852);
	                        float _2855 = saturate(-_2852);
	                        vec2 _2861 = _2846 + mix(vec2(_2855), vec2(-_2855), greaterThanEqual(_2846, vec2(0.0)));
	                        _2853.x = _2861.x;
	                        _2853.y = _2861.y;
	                        vec3 _910 = normalize(_2853);
	                        float _894;
	                        if ((_765.y & 1u) != 0u)
	                        {
	                            _894 = 1.0;
	                        }
	                        else
	                        {
	                            _894 = -1.0;
	                        }
	                        _935[1] = _911;
	                        _936[1].w = _894;
	                        _936[1].x = _910.x;
	                        _936[1].y = _910.y;
	                        _936[1].z = _910.z;
	                        vec2 _2903 = ((vec2(float(_764.x & 65535u), float((_764.x >> 16u) & 65535u)) * vec2(1.525902189314365386962890625e-05)) * 2.0) - vec2(1.0);
	                        float _2904 = _2903.x;
	                        float _2909 = (1.0 - abs(_2904)) - abs(_2903.y);
	                        vec3 _2910 = vec3(_2904, _2903.y, _2909);
	                        float _2912 = saturate(-_2909);
	                        vec2 _2918 = _2903 + mix(vec2(_2912), vec2(-_2912), greaterThanEqual(_2903, vec2(0.0)));
	                        _2910.x = _2918.x;
	                        _2910.y = _2918.y;
	                        vec3 _913 = normalize(_2910);
	                        vec2 _2925 = ((vec2(float((_764.y >> uint(1)) & 32767u), float((_764.y >> 16u) & 32767u)) * vec2(3.0518509447574615478515625e-05)) * 2.0) - vec2(1.0);
	                        float _2926 = _2925.x;
	                        float _2931 = (1.0 - abs(_2926)) - abs(_2925.y);
	                        vec3 _2932 = vec3(_2926, _2925.y, _2931);
	                        float _2934 = saturate(-_2931);
	                        vec2 _2940 = _2925 + mix(vec2(_2934), vec2(-_2934), greaterThanEqual(_2925, vec2(0.0)));
	                        _2932.x = _2940.x;
	                        _2932.y = _2940.y;
	                        vec3 _912 = normalize(_2932);
	                        float _893;
	                        if ((_764.y & 1u) != 0u)
	                        {
	                            _893 = 1.0;
	                        }
	                        else
	                        {
	                            _893 = -1.0;
	                        }
	                        _935[2] = _913;
	                        _936[2].w = _893;
	                        _936[2].x = _912.x;
	                        _936[2].y = _912.y;
	                        _936[2].z = _912.z;
	                        break;
	                    }
	                    else
	                    {
	                        uint _145 = _2460.x / 4u;
	                        vec4 _915 = _936[0];
	                        float _2482 = (float((g_Vertices_3[nonuniformEXT(_143)]._member0[_145] >> 12u) & 1023u) * 0.00195503421127796173095703125) - 1.0;
	                        float _2485 = (float((g_Vertices_3[nonuniformEXT(_143)]._member0[_145] >> 22u) & 1023u) * 0.00195503421127796173095703125) - 1.0;
	                        float _2489 = (1.0 - abs(_2482)) - abs(_2485);
	                        vec3 _2490 = vec3(_2482, _2485, _2489);
	                        float _2492 = saturate(-_2489);
	                        vec2 _2493 = vec2(_2482, _2485);
	                        vec2 _2499 = _2493 + mix(vec2(_2492), vec2(-_2492), greaterThanEqual(_2493, vec2(0.0)));
	                        _2490.x = _2499.x;
	                        _2490.y = _2499.y;
	                        vec3 _2504 = normalize(_2490);
	                        vec3 _914 = _2504;
	                        float _2505 = _2504.z;
	                        float _902;
	                        if (_2505 >= 0.0)
	                        {
	                            _902 = 1.0;
	                        }
	                        else
	                        {
	                            _902 = -1.0;
	                        }
	                        float _2512 = (-1.0) / (_902 + _2505);
	                        float _2513 = _2504.x;
	                        vec3 _903;
	                        vec3 _2521 = _903;
	                        _2521.x = 1.0 + (((_902 * _2513) * _2513) * _2512);
	                        _2521.y = _902 * ((_2513 * _2504.y) * _2512);
	                        _2521.z = (-_902) * _2513;
	                        _903 = _2521;
	                        float _2529 = float((g_Vertices_3[nonuniformEXT(_143)]._member0[_145] >> uint(1)) & 2047u) * 0.003069460391998291015625;
	                        vec3 _2535 = (_2521 * cos(_2529)) + (cross(_2504, _2521) * sin(_2529));
	                        vec4 _2537 = _915;
	                        _2537.x = _2535.x;
	                        _2537.y = _2535.y;
	                        _2537.z = _2535.z;
	                        _915 = _2537;
	                        float _904;
	                        if ((g_Vertices_3[nonuniformEXT(_143)]._member0[_145] & 1u) == 0u)
	                        {
	                            _904 = -1.0;
	                        }
	                        else
	                        {
	                            _904 = 1.0;
	                        }
	                        vec4 _2548 = _915;
	                        _2548.w = _904;
	                        _915 = _2548;
	                        _935[0] = _914;
	                        _936[0] = _2548;
	                        uint _148 = _2460.y / 4u;
	                        vec4 _917 = _936[1];
	                        float _2564 = (float((g_Vertices_3[nonuniformEXT(_143)]._member0[_148] >> 12u) & 1023u) * 0.00195503421127796173095703125) - 1.0;
	                        float _2567 = (float((g_Vertices_3[nonuniformEXT(_143)]._member0[_148] >> 22u) & 1023u) * 0.00195503421127796173095703125) - 1.0;
	                        float _2571 = (1.0 - abs(_2564)) - abs(_2567);
	                        vec3 _2572 = vec3(_2564, _2567, _2571);
	                        float _2574 = saturate(-_2571);
	                        vec2 _2575 = vec2(_2564, _2567);
	                        vec2 _2581 = _2575 + mix(vec2(_2574), vec2(-_2574), greaterThanEqual(_2575, vec2(0.0)));
	                        _2572.x = _2581.x;
	                        _2572.y = _2581.y;
	                        vec3 _2586 = normalize(_2572);
	                        vec3 _916 = _2586;
	                        float _2587 = _2586.z;
	                        float _899;
	                        if (_2587 >= 0.0)
	                        {
	                            _899 = 1.0;
	                        }
	                        else
	                        {
	                            _899 = -1.0;
	                        }
	                        float _2594 = (-1.0) / (_899 + _2587);
	                        float _2595 = _2586.x;
	                        vec3 _900;
	                        vec3 _2603 = _900;
	                        _2603.x = 1.0 + (((_899 * _2595) * _2595) * _2594);
	                        _2603.y = _899 * ((_2595 * _2586.y) * _2594);
	                        _2603.z = (-_899) * _2595;
	                        _900 = _2603;
	                        float _2611 = float((g_Vertices_3[nonuniformEXT(_143)]._member0[_148] >> uint(1)) & 2047u) * 0.003069460391998291015625;
	                        vec3 _2617 = (_2603 * cos(_2611)) + (cross(_2586, _2603) * sin(_2611));
	                        vec4 _2619 = _917;
	                        _2619.x = _2617.x;
	                        _2619.y = _2617.y;
	                        _2619.z = _2617.z;
	                        _917 = _2619;
	                        float _901;
	                        if ((g_Vertices_3[nonuniformEXT(_143)]._member0[_148] & 1u) == 0u)
	                        {
	                            _901 = -1.0;
	                        }
	                        else
	                        {
	                            _901 = 1.0;
	                        }
	                        vec4 _2630 = _917;
	                        _2630.w = _901;
	                        _917 = _2630;
	                        _935[1] = _916;
	                        _936[1] = _2630;
	                        uint _151 = _2460.z / 4u;
	                        vec4 _919 = _936[2];
	                        float _2646 = (float((g_Vertices_3[nonuniformEXT(_143)]._member0[_151] >> 12u) & 1023u) * 0.00195503421127796173095703125) - 1.0;
	                        float _2649 = (float((g_Vertices_3[nonuniformEXT(_143)]._member0[_151] >> 22u) & 1023u) * 0.00195503421127796173095703125) - 1.0;
	                        float _2653 = (1.0 - abs(_2646)) - abs(_2649);
	                        vec3 _2654 = vec3(_2646, _2649, _2653);
	                        float _2656 = saturate(-_2653);
	                        vec2 _2657 = vec2(_2646, _2649);
	                        vec2 _2663 = _2657 + mix(vec2(_2656), vec2(-_2656), greaterThanEqual(_2657, vec2(0.0)));
	                        _2654.x = _2663.x;
	                        _2654.y = _2663.y;
	                        vec3 _2668 = normalize(_2654);
	                        vec3 _918 = _2668;
	                        float _2669 = _2668.z;
	                        float _896;
	                        if (_2669 >= 0.0)
	                        {
	                            _896 = 1.0;
	                        }
	                        else
	                        {
	                            _896 = -1.0;
	                        }
	                        float _2676 = (-1.0) / (_896 + _2669);
	                        float _2677 = _2668.x;
	                        vec3 _897;
	                        vec3 _2685 = _897;
	                        _2685.x = 1.0 + (((_896 * _2677) * _2677) * _2676);
	                        _2685.y = _896 * ((_2677 * _2668.y) * _2676);
	                        _2685.z = (-_896) * _2677;
	                        _897 = _2685;
	                        float _2693 = float((g_Vertices_3[nonuniformEXT(_143)]._member0[_151] >> uint(1)) & 2047u) * 0.003069460391998291015625;
	                        vec3 _2699 = (_2685 * cos(_2693)) + (cross(_2668, _2685) * sin(_2693));
	                        vec4 _2701 = _919;
	                        _2701.x = _2699.x;
	                        _2701.y = _2699.y;
	                        _2701.z = _2699.z;
	                        _919 = _2701;
	                        float _898;
	                        if ((g_Vertices_3[nonuniformEXT(_143)]._member0[_151] & 1u) == 0u)
	                        {
	                            _898 = -1.0;
	                        }
	                        else
	                        {
	                            _898 = 1.0;
	                        }
	                        vec4 _2712 = _919;
	                        _2712.w = _898;
	                        _919 = _2712;
	                        _935[2] = _918;
	                        _936[2] = _2712;
	                        break;
	                    }
	                    break;
	                }
	            }
	            else
	            {
	                _935[0] = vec3(0.0);
	                _935[1] = vec3(0.0);
	                _935[2] = vec3(0.0);
	            }
	            if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTangentFieldInfo.y != 0)
	            {
	                ivec4 _920 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers;
	                uint _201 = uint(_920[g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTangentFieldInfo.z]);
	                uint _2990 = uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTangentFieldInfo.z);
	                ivec4 _891 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferStrideInBytes;
	                ivec4 _892 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferBindOffsetBytes;
	                uvec3 _3006 = (uvec3(uint(_891[_2990])) * _930) + uvec3(uint(_892[_2990]) + uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vTangentFieldInfo.x));
	                uint _3008 = _3006.x;
	                _936[0] = vec4(g_Vertices_1[nonuniformEXT(_201)]._member0[_3008 / 4u], g_Vertices_1[nonuniformEXT(_201)]._member0[(_3008 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_201)]._member0[(_3008 + 8u) / 4u], g_Vertices_1[nonuniformEXT(_201)]._member0[(_3008 + 12u) / 4u]);
	                uint _3014 = _3006.y;
	                _936[1] = vec4(g_Vertices_1[nonuniformEXT(_201)]._member0[_3014 / 4u], g_Vertices_1[nonuniformEXT(_201)]._member0[(_3014 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_201)]._member0[(_3014 + 8u) / 4u], g_Vertices_1[nonuniformEXT(_201)]._member0[(_3014 + 12u) / 4u]);
	                uint _3020 = _3006.z;
	                _936[2] = vec4(g_Vertices_1[nonuniformEXT(_201)]._member0[_3020 / 4u], g_Vertices_1[nonuniformEXT(_201)]._member0[(_3020 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_201)]._member0[(_3020 + 8u) / 4u], g_Vertices_1[nonuniformEXT(_201)]._member0[(_3020 + 12u) / 4u]);
	            }
	            else
	            {
	                _936[0] = vec4(0.0);
	                _936[1] = vec4(0.0);
	                _936[2] = vec4(0.0);
	            }
	            break;
	        } while(false);
	        _933 = 0;
	        for (;;)
	        {
	            if (!(_933 < 3))
	            {
	                break;
	            }
	            _939[_933].vNormalOs = _935[_933];
	            _939[_933].vTangentUOs_flTangentVSign = _936[_933];
	            _933++;
	            continue;
	        }
	        bool _937;
	        if (_g_rtx_material_data_.g_bPaintVertexColors)
	        {
	            _937 = true;
	        }
	        else
	        {
	            _937 = _g_rtx_material_data_.g_bVertexColor;
	        }
	        if (_937)
	        {
	            vec4 _938[3];
	            if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vColorFieldInfo.data[0].y != 0)
	            {
	                ivec4 _890 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nVertexAndIndexBuffers;
	                uint _239 = uint(_890[g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vColorFieldInfo.data[0].z]);
	                uint _3077 = uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vColorFieldInfo.data[0].z);
	                ivec4 _888 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferStrideInBytes;
	                ivec4 _889 = g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_nBufferBindOffsetBytes;
	                uvec3 _3093 = (uvec3(uint(_888[_3077])) * _930) + uvec3(uint(_889[_3077]) + uint(g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vColorFieldInfo.data[0].x));
	                if (g_Geometries_1._member0[uint(gl_InstanceCustomIndexEXT)].m_vColorFieldInfo.data[0].y == 2)
	                {
	                    uint _3135 = _3093.x;
	                    _938[0] = vec4(g_Vertices_1[nonuniformEXT(_239)]._member0[_3135 / 4u], g_Vertices_1[nonuniformEXT(_239)]._member0[(_3135 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_239)]._member0[(_3135 + 8u) / 4u], g_Vertices_1[nonuniformEXT(_239)]._member0[(_3135 + 12u) / 4u]);
	                    uint _3141 = _3093.y;
	                    _938[1] = vec4(g_Vertices_1[nonuniformEXT(_239)]._member0[_3141 / 4u], g_Vertices_1[nonuniformEXT(_239)]._member0[(_3141 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_239)]._member0[(_3141 + 8u) / 4u], g_Vertices_1[nonuniformEXT(_239)]._member0[(_3141 + 12u) / 4u]);
	                    uint _3147 = _3093.z;
	                    _938[2] = vec4(g_Vertices_1[nonuniformEXT(_239)]._member0[_3147 / 4u], g_Vertices_1[nonuniformEXT(_239)]._member0[(_3147 + 4u) / 4u], g_Vertices_1[nonuniformEXT(_239)]._member0[(_3147 + 8u) / 4u], g_Vertices_1[nonuniformEXT(_239)]._member0[(_3147 + 12u) / 4u]);
	                }
	                else
	                {
	                    uint _241 = _3093.x / 4u;
	                    _938[0] = vec4(uvec4(g_Vertices_3[nonuniformEXT(_239)]._member0[_241] & 255u, (g_Vertices_3[nonuniformEXT(_239)]._member0[_241] & 65280u) >> uint(8), (g_Vertices_3[nonuniformEXT(_239)]._member0[_241] & 16711680u) >> uint(16), (g_Vertices_3[nonuniformEXT(_239)]._member0[_241] & 4278190080u) >> uint(24))) * vec4(0.0039215688593685626983642578125);
	                    uint _244 = _3093.y / 4u;
	                    _938[1] = vec4(uvec4(g_Vertices_3[nonuniformEXT(_239)]._member0[_244] & 255u, (g_Vertices_3[nonuniformEXT(_239)]._member0[_244] & 65280u) >> uint(8), (g_Vertices_3[nonuniformEXT(_239)]._member0[_244] & 16711680u) >> uint(16), (g_Vertices_3[nonuniformEXT(_239)]._member0[_244] & 4278190080u) >> uint(24))) * vec4(0.0039215688593685626983642578125);
	                    uint _247 = _3093.z / 4u;
	                    _938[2] = vec4(uvec4(g_Vertices_3[nonuniformEXT(_239)]._member0[_247] & 255u, (g_Vertices_3[nonuniformEXT(_239)]._member0[_247] & 65280u) >> uint(8), (g_Vertices_3[nonuniformEXT(_239)]._member0[_247] & 16711680u) >> uint(16), (g_Vertices_3[nonuniformEXT(_239)]._member0[_247] & 4278190080u) >> uint(24))) * vec4(0.0039215688593685626983642578125);
	                }
	            }
	            else
	            {
	                _938[0] = vec4(0.0);
	                _938[1] = vec4(0.0);
	                _938[2] = vec4(0.0);
	            }
	            _933 = 0;
	            for (;;)
	            {
	                if (!(_933 < 3))
	                {
	                    break;
	                }
	                _939[_933].vVertexColor = _938[_933];
	                _933++;
	                continue;
	            }
	        }
	        vec3 _812 = _939[0].vPositionOs;
	        vec2 _811 = _939[0].vTexCoord;
	        vec4 _810 = _939[0].vVertexColor;
	        vec3 _809 = _939[0].vNormalOs;
	        vec4 _808 = _939[0].vTangentUOs_flTangentVSign;
	        vec3 _815 = vec3(0.0);
	        vec4 _814 = vec4(0.0);
	        vec4 _813 = vec4(0.0);
	        mat3x4 _3179 = transpose(gl_ObjectToWorldEXT);
	        mat3x4 _3181 = transpose(gl_WorldToObjectEXT);
	        mat3 _885;
	        mat3 _3184 = _885;
	        _3184[0] = _3181[0].xyz;
	        _3184[1] = _3181[1].xyz;
	        _3184[2] = _3181[2].xyz;
	        _885 = _3184;
	        mat3 _3192 = transpose(_3184);
	        vec4 _3206 = vec4(uvec4(g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 255u, (g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 65280u) >> uint(8), (g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 16711680u) >> uint(16), (g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 4278190080u) >> uint(24))) * vec4(0.0039215688593685626983642578125);
	        vec4 _884 = _3206;
	        vec3 _3207 = _3206.xyz;
	        vec3 _3208 = _3207 * vec3(0.077399380505084991455078125);
	        vec3 _3211 = pow((_3207 * vec3(0.947867333889007568359375)) + vec3(0.052132703363895416259765625), vec3(2.400000095367431640625));
	        float _881;
	        if (_3206.x <= 0.040449999272823333740234375)
	        {
	            _881 = _3208.x;
	        }
	        else
	        {
	            _881 = _3211.x;
	        }
	        float _882;
	        if (_3206.y <= 0.040449999272823333740234375)
	        {
	            _882 = _3208.y;
	        }
	        else
	        {
	            _882 = _3211.y;
	        }
	        float _883;
	        if (_3206.z <= 0.040449999272823333740234375)
	        {
	            _883 = _3208.z;
	        }
	        else
	        {
	            _883 = _3211.z;
	        }
	        vec3 _3236 = vec3(_881, _882, _883);
	        vec4 _3238 = _884;
	        _3238.x = _3236.x;
	        _3238.y = _3236.y;
	        _3238.z = _3236.z;
	        _884 = _3238;
	        vec4 _3245 = _814;
	        _3245.x = _3238.x;
	        _3245.y = _3238.y;
	        _3245.z = _3238.z;
	        _3245.w = _3238.w;
	        _814 = _3245;
	        bool _886;
	        if (_g_rtx_material_data_.g_bPaintVertexColors)
	        {
	            _886 = true;
	        }
	        else
	        {
	            _886 = _g_rtx_material_data_.g_bVertexColor;
	        }
	        if (_886)
	        {
	            vec3 _3267 = _810.xyz * vec3(0.077399380505084991455078125);
	            vec3 _3270 = pow((_810.xyz * vec3(0.947867333889007568359375)) + vec3(0.052132703363895416259765625), vec3(2.400000095367431640625));
	            float _878;
	            if (_810.x <= 0.040449999272823333740234375)
	            {
	                _878 = _3267.x;
	            }
	            else
	            {
	                _878 = _3270.x;
	            }
	            float _879;
	            if (_810.y <= 0.040449999272823333740234375)
	            {
	                _879 = _3267.y;
	            }
	            else
	            {
	                _879 = _3270.y;
	            }
	            float _880;
	            if (_810.z <= 0.040449999272823333740234375)
	            {
	                _880 = _3267.z;
	            }
	            else
	            {
	                _880 = _3270.z;
	            }
	            vec3 _3296 = _814.xyz * vec3(_878, _879, _880);
	            vec4 _3298 = _814;
	            _3298.x = _3296.x;
	            _3298.y = _3296.y;
	            _3298.z = _3296.z;
	            _3298.w = _3298.w * _810.w;
	            _814 = _3298;
	        }
	        vec4 _887;
	        vec4 _3312 = _887;
	        _3312.x = _808.x;
	        _3312.y = _808.y;
	        _3312.z = _808.z;
	        _3312.w = _808.w;
	        _887 = _3312;
	        vec3 _3322 = normalize(_809.xyz * _3192);
	        vec3 _3325 = normalize(_3312.xyz * _3192);
	        vec4 _3327 = _813;
	        _3327.x = _3325.x;
	        _3327.y = _3325.y;
	        _3327.z = _3325.z;
	        _3327.w = _3312.w;
	        _813 = _3327;
	        vec3 _3336 = _815;
	        _3336.x = _3322.x;
	        _3336.y = _3322.y;
	        _3336.z = _3322.z;
	        _815 = _3336;
	        vec4 _876 = _811.xyxy;
	        bool _877;
	        if (_g_rtx_material_data_.g_bTexCoordScaleByModel)
	        {
	            _877 = true;
	        }
	        else
	        {
	            _877 = _g_rtx_material_data_.g_bTexCoord2ScaleByModel;
	        }
	        if (_877)
	        {
	            vec4 _3357 = _876;
	            bvec4 _3359 = greaterThanEqual(_3357.xyzw, vec4(0.0));
	            vec4 _3360 = _3179[0];
	            vec4 _3362 = _3179[1];
	            vec4 _3364 = _3179[2];
	            float _3367 = length(vec3(_3360.x, _3362.x, _3364.x));
	            float _3372 = length(vec3(_3360.y, _3362.y, _3364.y));
	            float _3377 = length(vec3(_3360.z, _3362.z, _3364.z));
	            if (_g_rtx_material_data_.g_bTexCoordScaleByModel)
	            {
	                vec4 _3382 = vec4(_3367, _3372, _3377, 1.0);
	                if (_3359.x)
	                {
	                    vec4 _3396 = _876;
	                    _3396.x = ((_3396.x - _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.x) * dot(_3382, _g_rtx_material_data_.g_vTexCoordScaleByModelU.xyzw)) + _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.x;
	                    _876 = _3396;
	                }
	                if (_3359.y)
	                {
	                    vec4 _3408 = _876;
	                    _3408.y = ((_3408.y - _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.y) * dot(_3382, _g_rtx_material_data_.g_vTexCoordScaleByModelV.xyzw)) + _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.y;
	                    _876 = _3408;
	                }
	            }
	            if (_g_rtx_material_data_.g_bTexCoord2ScaleByModel)
	            {
	                vec4 _3418 = vec4(_3367, _3372, _3377, 1.0);
	                if (_3359.z)
	                {
	                    vec4 _3432 = _876;
	                    _3432.z = ((_3432.z - _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.x) * dot(_3418, _g_rtx_material_data_.g_vTexCoord2ScaleByModelU.xyzw)) + _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.x;
	                    _876 = _3432;
	                }
	                if (_3359.w)
	                {
	                    vec4 _3444 = _876;
	                    _3444.w = ((_3444.w - _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.y) * dot(_3418, _g_rtx_material_data_.g_vTexCoord2ScaleByModelV.xyzw)) + _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.y;
	                    _876 = _3444;
	                }
	            }
	        }
	        vec3 _763 = _815;
	        vec4 _762 = _876;
	        vec3 _761 = (vec4(_812.xyz, 1.0) * _3179) - PerViewConstantBuffer_t.g_vCameraPositionWs.xyz;
	        vec4 _760 = _814;
	        vec4 _759 = _813;
	        vec3 _807 = _939[1].vPositionOs;
	        vec2 _806 = _939[1].vTexCoord;
	        vec4 _805 = _939[1].vVertexColor;
	        vec3 _804 = _939[1].vNormalOs;
	        vec4 _803 = _939[1].vTangentUOs_flTangentVSign;
	        vec3 _818 = vec3(0.0);
	        vec4 _817 = vec4(0.0);
	        vec4 _816 = vec4(0.0);
	        mat3x4 _3466 = transpose(gl_ObjectToWorldEXT);
	        mat3x4 _3468 = transpose(gl_WorldToObjectEXT);
	        mat3 _873;
	        mat3 _3471 = _873;
	        _3471[0] = _3468[0].xyz;
	        _3471[1] = _3468[1].xyz;
	        _3471[2] = _3468[2].xyz;
	        _873 = _3471;
	        mat3 _3479 = transpose(_3471);
	        vec4 _3493 = vec4(uvec4(g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 255u, (g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 65280u) >> uint(8), (g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 16711680u) >> uint(16), (g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 4278190080u) >> uint(24))) * vec4(0.0039215688593685626983642578125);
	        vec4 _872 = _3493;
	        vec3 _3494 = _3493.xyz;
	        vec3 _3495 = _3494 * vec3(0.077399380505084991455078125);
	        vec3 _3498 = pow((_3494 * vec3(0.947867333889007568359375)) + vec3(0.052132703363895416259765625), vec3(2.400000095367431640625));
	        float _869;
	        if (_3493.x <= 0.040449999272823333740234375)
	        {
	            _869 = _3495.x;
	        }
	        else
	        {
	            _869 = _3498.x;
	        }
	        float _870;
	        if (_3493.y <= 0.040449999272823333740234375)
	        {
	            _870 = _3495.y;
	        }
	        else
	        {
	            _870 = _3498.y;
	        }
	        float _871;
	        if (_3493.z <= 0.040449999272823333740234375)
	        {
	            _871 = _3495.z;
	        }
	        else
	        {
	            _871 = _3498.z;
	        }
	        vec3 _3523 = vec3(_869, _870, _871);
	        vec4 _3525 = _872;
	        _3525.x = _3523.x;
	        _3525.y = _3523.y;
	        _3525.z = _3523.z;
	        _872 = _3525;
	        vec4 _3532 = _817;
	        _3532.x = _3525.x;
	        _3532.y = _3525.y;
	        _3532.z = _3525.z;
	        _3532.w = _3525.w;
	        _817 = _3532;
	        bool _874;
	        if (_g_rtx_material_data_.g_bPaintVertexColors)
	        {
	            _874 = true;
	        }
	        else
	        {
	            _874 = _g_rtx_material_data_.g_bVertexColor;
	        }
	        if (_874)
	        {
	            vec3 _3554 = _805.xyz * vec3(0.077399380505084991455078125);
	            vec3 _3557 = pow((_805.xyz * vec3(0.947867333889007568359375)) + vec3(0.052132703363895416259765625), vec3(2.400000095367431640625));
	            float _866;
	            if (_805.x <= 0.040449999272823333740234375)
	            {
	                _866 = _3554.x;
	            }
	            else
	            {
	                _866 = _3557.x;
	            }
	            float _867;
	            if (_805.y <= 0.040449999272823333740234375)
	            {
	                _867 = _3554.y;
	            }
	            else
	            {
	                _867 = _3557.y;
	            }
	            float _868;
	            if (_805.z <= 0.040449999272823333740234375)
	            {
	                _868 = _3554.z;
	            }
	            else
	            {
	                _868 = _3557.z;
	            }
	            vec3 _3583 = _817.xyz * vec3(_866, _867, _868);
	            vec4 _3585 = _817;
	            _3585.x = _3583.x;
	            _3585.y = _3583.y;
	            _3585.z = _3583.z;
	            _3585.w = _3585.w * _805.w;
	            _817 = _3585;
	        }
	        vec4 _875;
	        vec4 _3599 = _875;
	        _3599.x = _803.x;
	        _3599.y = _803.y;
	        _3599.z = _803.z;
	        _3599.w = _803.w;
	        _875 = _3599;
	        vec3 _3609 = normalize(_804.xyz * _3479);
	        vec3 _3612 = normalize(_3599.xyz * _3479);
	        vec4 _3614 = _816;
	        _3614.x = _3612.x;
	        _3614.y = _3612.y;
	        _3614.z = _3612.z;
	        _3614.w = _3599.w;
	        _816 = _3614;
	        vec3 _3623 = _818;
	        _3623.x = _3609.x;
	        _3623.y = _3609.y;
	        _3623.z = _3609.z;
	        _818 = _3623;
	        vec4 _864 = _806.xyxy;
	        bool _865;
	        if (_g_rtx_material_data_.g_bTexCoordScaleByModel)
	        {
	            _865 = true;
	        }
	        else
	        {
	            _865 = _g_rtx_material_data_.g_bTexCoord2ScaleByModel;
	        }
	        if (_865)
	        {
	            vec4 _3644 = _864;
	            bvec4 _3646 = greaterThanEqual(_3644.xyzw, vec4(0.0));
	            vec4 _3647 = _3466[0];
	            vec4 _3649 = _3466[1];
	            vec4 _3651 = _3466[2];
	            float _3654 = length(vec3(_3647.x, _3649.x, _3651.x));
	            float _3659 = length(vec3(_3647.y, _3649.y, _3651.y));
	            float _3664 = length(vec3(_3647.z, _3649.z, _3651.z));
	            if (_g_rtx_material_data_.g_bTexCoordScaleByModel)
	            {
	                vec4 _3669 = vec4(_3654, _3659, _3664, 1.0);
	                if (_3646.x)
	                {
	                    vec4 _3683 = _864;
	                    _3683.x = ((_3683.x - _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.x) * dot(_3669, _g_rtx_material_data_.g_vTexCoordScaleByModelU.xyzw)) + _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.x;
	                    _864 = _3683;
	                }
	                if (_3646.y)
	                {
	                    vec4 _3695 = _864;
	                    _3695.y = ((_3695.y - _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.y) * dot(_3669, _g_rtx_material_data_.g_vTexCoordScaleByModelV.xyzw)) + _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.y;
	                    _864 = _3695;
	                }
	            }
	            if (_g_rtx_material_data_.g_bTexCoord2ScaleByModel)
	            {
	                vec4 _3705 = vec4(_3654, _3659, _3664, 1.0);
	                if (_3646.z)
	                {
	                    vec4 _3719 = _864;
	                    _3719.z = ((_3719.z - _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.x) * dot(_3705, _g_rtx_material_data_.g_vTexCoord2ScaleByModelU.xyzw)) + _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.x;
	                    _864 = _3719;
	                }
	                if (_3646.w)
	                {
	                    vec4 _3731 = _864;
	                    _3731.w = ((_3731.w - _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.y) * dot(_3705, _g_rtx_material_data_.g_vTexCoord2ScaleByModelV.xyzw)) + _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.y;
	                    _864 = _3731;
	                }
	            }
	        }
	        vec3 _758 = _818;
	        vec4 _757 = _864;
	        vec3 _756 = (vec4(_807.xyz, 1.0) * _3466) - PerViewConstantBuffer_t.g_vCameraPositionWs.xyz;
	        vec4 _755 = _817;
	        vec4 _754 = _816;
	        vec3 _802 = _939[2].vPositionOs;
	        vec2 _801 = _939[2].vTexCoord;
	        vec4 _800 = _939[2].vVertexColor;
	        vec3 _799 = _939[2].vNormalOs;
	        vec4 _798 = _939[2].vTangentUOs_flTangentVSign;
	        vec3 _821 = vec3(0.0);
	        vec4 _820 = vec4(0.0);
	        vec4 _819 = vec4(0.0);
	        mat3x4 _3753 = transpose(gl_ObjectToWorldEXT);
	        mat3x4 _3755 = transpose(gl_WorldToObjectEXT);
	        mat3 _861;
	        mat3 _3758 = _861;
	        _3758[0] = _3755[0].xyz;
	        _3758[1] = _3755[1].xyz;
	        _3758[2] = _3755[2].xyz;
	        _861 = _3758;
	        mat3 _3766 = transpose(_3758);
	        vec4 _3780 = vec4(uvec4(g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 255u, (g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 65280u) >> uint(8), (g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 16711680u) >> uint(16), (g_instanceBuffer._member0[uint(gl_InstanceID)].nSrgbColor & 4278190080u) >> uint(24))) * vec4(0.0039215688593685626983642578125);
	        vec4 _860 = _3780;
	        vec3 _3781 = _3780.xyz;
	        vec3 _3782 = _3781 * vec3(0.077399380505084991455078125);
	        vec3 _3785 = pow((_3781 * vec3(0.947867333889007568359375)) + vec3(0.052132703363895416259765625), vec3(2.400000095367431640625));
	        float _857;
	        if (_3780.x <= 0.040449999272823333740234375)
	        {
	            _857 = _3782.x;
	        }
	        else
	        {
	            _857 = _3785.x;
	        }
	        float _858;
	        if (_3780.y <= 0.040449999272823333740234375)
	        {
	            _858 = _3782.y;
	        }
	        else
	        {
	            _858 = _3785.y;
	        }
	        float _859;
	        if (_3780.z <= 0.040449999272823333740234375)
	        {
	            _859 = _3782.z;
	        }
	        else
	        {
	            _859 = _3785.z;
	        }
	        vec3 _3810 = vec3(_857, _858, _859);
	        vec4 _3812 = _860;
	        _3812.x = _3810.x;
	        _3812.y = _3810.y;
	        _3812.z = _3810.z;
	        _860 = _3812;
	        vec4 _3819 = _820;
	        _3819.x = _3812.x;
	        _3819.y = _3812.y;
	        _3819.z = _3812.z;
	        _3819.w = _3812.w;
	        _820 = _3819;
	        bool _862;
	        if (_g_rtx_material_data_.g_bPaintVertexColors)
	        {
	            _862 = true;
	        }
	        else
	        {
	            _862 = _g_rtx_material_data_.g_bVertexColor;
	        }
	        if (_862)
	        {
	            vec3 _3841 = _800.xyz * vec3(0.077399380505084991455078125);
	            vec3 _3844 = pow((_800.xyz * vec3(0.947867333889007568359375)) + vec3(0.052132703363895416259765625), vec3(2.400000095367431640625));
	            float _854;
	            if (_800.x <= 0.040449999272823333740234375)
	            {
	                _854 = _3841.x;
	            }
	            else
	            {
	                _854 = _3844.x;
	            }
	            float _855;
	            if (_800.y <= 0.040449999272823333740234375)
	            {
	                _855 = _3841.y;
	            }
	            else
	            {
	                _855 = _3844.y;
	            }
	            float _856;
	            if (_800.z <= 0.040449999272823333740234375)
	            {
	                _856 = _3841.z;
	            }
	            else
	            {
	                _856 = _3844.z;
	            }
	            vec3 _3870 = _820.xyz * vec3(_854, _855, _856);
	            vec4 _3872 = _820;
	            _3872.x = _3870.x;
	            _3872.y = _3870.y;
	            _3872.z = _3870.z;
	            _3872.w = _3872.w * _800.w;
	            _820 = _3872;
	        }
	        vec4 _863;
	        vec4 _3886 = _863;
	        _3886.x = _798.x;
	        _3886.y = _798.y;
	        _3886.z = _798.z;
	        _3886.w = _798.w;
	        _863 = _3886;
	        vec3 _3896 = normalize(_799.xyz * _3766);
	        vec3 _3899 = normalize(_3886.xyz * _3766);
	        vec4 _3901 = _819;
	        _3901.x = _3899.x;
	        _3901.y = _3899.y;
	        _3901.z = _3899.z;
	        _3901.w = _3886.w;
	        _819 = _3901;
	        vec3 _3910 = _821;
	        _3910.x = _3896.x;
	        _3910.y = _3896.y;
	        _3910.z = _3896.z;
	        _821 = _3910;
	        vec4 _852 = _801.xyxy;
	        bool _853;
	        if (_g_rtx_material_data_.g_bTexCoordScaleByModel)
	        {
	            _853 = true;
	        }
	        else
	        {
	            _853 = _g_rtx_material_data_.g_bTexCoord2ScaleByModel;
	        }
	        if (_853)
	        {
	            vec4 _3931 = _852;
	            bvec4 _3933 = greaterThanEqual(_3931.xyzw, vec4(0.0));
	            vec4 _3934 = _3753[0];
	            vec4 _3936 = _3753[1];
	            vec4 _3938 = _3753[2];
	            float _3941 = length(vec3(_3934.x, _3936.x, _3938.x));
	            float _3946 = length(vec3(_3934.y, _3936.y, _3938.y));
	            float _3951 = length(vec3(_3934.z, _3936.z, _3938.z));
	            if (_g_rtx_material_data_.g_bTexCoordScaleByModel)
	            {
	                vec4 _3956 = vec4(_3941, _3946, _3951, 1.0);
	                if (_3933.x)
	                {
	                    vec4 _3970 = _852;
	                    _3970.x = ((_3970.x - _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.x) * dot(_3956, _g_rtx_material_data_.g_vTexCoordScaleByModelU.xyzw)) + _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.x;
	                    _852 = _3970;
	                }
	                if (_3933.y)
	                {
	                    vec4 _3982 = _852;
	                    _3982.y = ((_3982.y - _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.y) * dot(_3956, _g_rtx_material_data_.g_vTexCoordScaleByModelV.xyzw)) + _g_rtx_material_data_.g_vTexCoordScaleByModelOrigin.y;
	                    _852 = _3982;
	                }
	            }
	            if (_g_rtx_material_data_.g_bTexCoord2ScaleByModel)
	            {
	                vec4 _3992 = vec4(_3941, _3946, _3951, 1.0);
	                if (_3933.z)
	                {
	                    vec4 _4006 = _852;
	                    _4006.z = ((_4006.z - _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.x) * dot(_3992, _g_rtx_material_data_.g_vTexCoord2ScaleByModelU.xyzw)) + _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.x;
	                    _852 = _4006;
	                }
	                if (_3933.w)
	                {
	                    vec4 _4018 = _852;
	                    _4018.w = ((_4018.w - _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.y) * dot(_3992, _g_rtx_material_data_.g_vTexCoord2ScaleByModelV.xyzw)) + _g_rtx_material_data_.g_vTexCoord2ScaleByModelOrigin.y;
	                    _852 = _4018;
	                }
	            }
	        }
	        vec3 _4028 = (vec4(_802.xyz, 1.0) * _3753) - PerViewConstantBuffer_t.g_vCameraPositionWs.xyz;
	        vec3 _753 = _821;
	        vec3 _752 = _4028;
	        vec3 _787 = ((_763 * ((1.0 - attrs.barycentrics.x) - attrs.barycentrics.y)) + (_758 * attrs.barycentrics.x)) + (_821 * attrs.barycentrics.y);
	        vec4 _786 = ((_762 * ((1.0 - attrs.barycentrics.x) - attrs.barycentrics.y)) + (_757 * attrs.barycentrics.x)) + (_852 * attrs.barycentrics.y);
	        vec4 _785 = ((_760 * ((1.0 - attrs.barycentrics.x) - attrs.barycentrics.y)) + (_755 * attrs.barycentrics.x)) + (_820 * attrs.barycentrics.y);
	        vec4 _784 = ((_759 * ((1.0 - attrs.barycentrics.x) - attrs.barycentrics.y)) + (_754 * attrs.barycentrics.x)) + (_819 * attrs.barycentrics.y);
	        vec3 _783 = normalize(cross(_756 - _761, _4028 - _761));
	        bool _846;
	        if (!(gl_HitKindEXT == 254u))
	        {
	            _846 = !_g_rtx_material_data_.g_bUseFrontFaceNormalsForBackFaces;
	        }
	        else
	        {
	            _846 = false;
	        }
	        float _845;
	        if (_784.w > 0.0)
	        {
	            _845 = 1.0;
	        }
	        else
	        {
	            _845 = -1.0;
	        }
	        float _4106 = 1.0 / length(_787);
	        vec3 _832 = _787 * _4106;
	        vec3 _767 = _784.xyz * _4106;
	        vec3 _766 = (cross(_787, _784.xyz) * _845) * _4106;
	        if (_846)
	        {
	            _832 *= (-1.0);
	        }
	        vec3 _833 = _832;
	        vec3 _769 = _767;
	        vec3 _768 = _766;
	        vec3 _847;
	        if (_846)
	        {
	            _847 = -_783;
	        }
	        else
	        {
	            _847 = _783;
	        }
	        float _844;
	        if (_g_rtx_material_data_.g_flAlbedoScrollQuantize1 != 0.0)
	        {
	            _844 = round(PerViewConstantBuffer_t.g_flGameTime / _g_rtx_material_data_.g_flAlbedoScrollQuantize1) * _g_rtx_material_data_.g_flAlbedoScrollQuantize1;
	        }
	        else
	        {
	            _844 = PerViewConstantBuffer_t.g_flGameTime;
	        }
	        vec2 _4143 = (_786.xy + fract(_g_rtx_material_data_.g_vAlbedoScrollSpeed1 * _844)).xy;
	        vec2 _4145;
	        _4145.x = _4143.x;
	        _4145.y = _4143.y;
	        vec4 _4153 = textureLod(nonuniformEXT(sampler2D(g_bindless_Texture2D_float4[_g_rtx_material_data_.g_tTintMask], g_bindless_Sampler[_g_rtx_material_data_.g_sAniso])), _4145.xy, 0.0);
	        float _4154 = _4153.x;
	        vec4 _4159 = textureLod(nonuniformEXT(sampler2D(g_bindless_Texture2D_float4[_g_rtx_material_data_.g_tColor], g_bindless_Sampler[_g_rtx_material_data_.g_sAniso])), _4145.xy, 0.0);
	        vec3 _4160 = _4159.xyz;
	        vec3 _848;
	        float _849;
	        if (_g_rtx_material_data_.g_bApplyTintToVertexColors1)
	        {
	            if (_g_rtx_material_data_.g_bMaskVertexColorTint1)
	            {
	                _849 = _4154;
	            }
	            else
	            {
	                _849 = 1.0;
	            }
	            _848 = mix(_4160, _4160 * _785.xyz, vec3(_849 * _g_rtx_material_data_.g_fVertexColorStrength1));
	        }
	        else
	        {
	            _848 = _4160;
	        }
	        vec3 _4181 = _848;
	        vec3 _4184 = (vec4(_4181, 1.0) * _g_rtx_material_data_.g_mAlbedoColorCorrect).xyz;
	        if (_g_rtx_material_data_.g_bMaskColorTint1)
	        {
	            _849 = _4154;
	        }
	        else
	        {
	            _849 = 1.0;
	        }
	        float _4193 = _849;
	        vec3 _4195 = mix(_4184, (vec4(_4184, 1.0) * _g_rtx_material_data_.g_mTextureColorTint).xyz, vec3(_4193));
	        if (!_g_rtx_material_data_.g_bApplyTintToVertexColors1)
	        {
	            if (_g_rtx_material_data_.g_bMaskVertexColorTint1)
	            {
	                _849 = _4154;
	            }
	            else
	            {
	                _849 = 1.0;
	            }
	            _848 = mix(_4195, _4195 * _785.xyz, vec3(_849 * _g_rtx_material_data_.g_fVertexColorStrength1));
	        }
	        else
	        {
	            _848 = _4195;
	        }
	        float _843;
	        if (_g_rtx_material_data_.g_flNormalAndRoughnessScrollQuantize1 != 0.0)
	        {
	            _843 = round(PerViewConstantBuffer_t.g_flGameTime / _g_rtx_material_data_.g_flNormalAndRoughnessScrollQuantize1) * _g_rtx_material_data_.g_flNormalAndRoughnessScrollQuantize1;
	        }
	        else
	        {
	            _843 = PerViewConstantBuffer_t.g_flGameTime;
	        }
	        vec2 _4233 = (_786.xy + fract(_g_rtx_material_data_.g_vNormalAndRoughnessScrollSpeed1.xy * _843)).xy;
	        vec2 _4235;
	        _4235.x = _4233.x;
	        _4235.y = _4233.y;
	        vec4 _4243 = textureLod(nonuniformEXT(sampler2D(g_bindless_Texture2D_float4[_g_rtx_material_data_.g_tNormalRoughness], g_bindless_Sampler[_g_rtx_material_data_.g_sAniso])), _4235.xy, 0.0);
	        float _4247 = _4243.x;
	        float _4248 = _4243.y;
	        float _4250 = (_4247 + _4248) - 1.00392162799835205078125;
	        float _4251 = _4247 - _4248;
	        vec3 _4258 = normalize(vec3(vec2(_4250, _4251), (1.0 - abs(_4250)) - abs(_4251)));
	        vec3 _4259 = abs(_4258);
	        vec2 _4272 = (-vec2(_4258.x, (-1.0) * _4258.y)) / vec2(max(_4259.z, 0.0078125 * max(_4259.x, _4259.y)));
	        vec3 _850 = vec3(1.0);
	        float _851;
	        if (_g_rtx_material_data_.g_bSelfIllum)
	        {
	            float _842;
	            if (_g_rtx_material_data_.g_flSelfIllumScrollQuantize1 != 0.0)
	            {
	                _842 = round(PerViewConstantBuffer_t.g_flGameTime / _g_rtx_material_data_.g_flSelfIllumScrollQuantize1) * _g_rtx_material_data_.g_flSelfIllumScrollQuantize1;
	            }
	            else
	            {
	                _842 = PerViewConstantBuffer_t.g_flGameTime;
	            }
	            vec2 _4305 = (_786.xy + fract(_g_rtx_material_data_.g_vSelfIllumScrollSpeed1.xy * _842)).xy;
	            vec2 _4307;
	            _4307.x = _4305.x;
	            _4307.y = _4305.y;
	            vec3 _4313 = vec3(1.0);
	            _4313.x = _g_rtx_material_data_.g_vSelfIllumTint1.x;
	            _4313.y = _g_rtx_material_data_.g_vSelfIllumTint1.y;
	            _4313.z = _g_rtx_material_data_.g_vSelfIllumTint1.z;
	            vec3 _4325 = mix(_4313.xyz, _4313.xyz * _848.xyz, vec3(_g_rtx_material_data_.g_flSelfIllumAlbedoFactor1));
	            vec3 _4327 = _4313;
	            _4327.x = _4325.x;
	            _4327.y = _4325.y;
	            _4327.z = _4325.z;
	            _850 = _4327;
	            _849 = textureLod(nonuniformEXT(sampler2D(g_bindless_Texture2D_float4[_g_rtx_material_data_.g_tSelfIllumMask], g_bindless_Sampler[_g_rtx_material_data_.g_sTrilinearWrap])), _4307.xy, 0.0).x;
	            _851 = _g_rtx_material_data_.g_flSelfIllumScale1;
	        }
	        else
	        {
	            _849 = 1.0;
	            _851 = 0.0;
	        }
	        float _829 = 0.039999999105930328369140625;
	        vec3 _825 = normalize(_833 - ((_769 * _4272.x) + (_768 * _4272.y)));
	        vec3 _824 = _833;
	        vec3 _823 = _847;
	        bool _822 = _846;
	        float _826 = _849 * _851;
	        vec3 _831 = mix(_848.xyz, _850.xyz, vec3(_849 * saturate(_851)));
	        vec2 _828 = _4243.zz;
	        float _830 = _4159.w;
	        vec3 _827 = vec3(0.0);
	        vec3 _797 = _831;
	        float _796 = _830;
	        float _795 = _829;
	        vec2 _794 = _828;
	        vec3 _793 = _827;
	        float _792 = _826;
	        vec3 _791 = _825;
	        vec3 _790 = _824;
	        vec3 _789 = _823;
	        bool _788 = _822;
	        vec3 _840[3] = vec3[](_761, _756, _752);
	        vec3 _841[3] = vec3[](_763, _758, _753);
	        vec3 _4386 = ((_840[0] * ((1.0 - attrs.barycentrics.x) - attrs.barycentrics.y)) + (_840[1] * attrs.barycentrics.x)) + (_840[2] * attrs.barycentrics.y);
	        vec3 _834[3];
	        _834[0] = _4386 - (_841[0] * dot(_4386 - _840[0], _841[0]));
	        _834[1] = _4386 - (_841[1] * dot(_4386 - _840[1], _841[1]));
	        _834[2] = _4386 - (_841[2] * dot(_4386 - _840[2], _841[2]));
	        vec3 _4426 = ((_834[0] * ((1.0 - attrs.barycentrics.x) - attrs.barycentrics.y)) + (_834[1] * attrs.barycentrics.x)) + (_834[2] * attrs.barycentrics.y);
	        vec3 _835[3];
	        _835[0] = cross(_840[0] - _840[1], _823);
	        _835[1] = cross(_840[1] - _840[2], _823);
	        _835[2] = cross(_840[2] - _840[0], _823);
	        float _836 = dot(_4426 - _4386, _823);
	        vec3 _837 = _4426;
	        int _838 = 0;
	        for (;;)
	        {
	            bool _4442_ladder_break = false;
	            do
	            {
	                if (!(_838 < 3))
	                {
	                    _4442_ladder_break = true;
	                    break;
	                }
	                if (_836 > 0.00999999977648258209228515625)
	                {
	                    _4442_ladder_break = true;
	                    break;
	                }
	                if (dot(_835[_838], _835[_838]) == 0.0)
	                {
	                    break;
	                }
	                _835[_838] = normalize(_835[_838]);
	                int _839 = 0;
	                for (;;)
	                {
	                    if (!(_839 < 3))
	                    {
	                        break;
	                    }
	                    vec3 _4480 = _841[_839] - (_835[_838] * dot(_835[_838], _841[_839]));
	                    _834[_839] = _4386 - (_4480 * dot(_4386 - _840[_839], _4480));
	                    _839++;
	                    continue;
	                }
	                vec3 _4504 = ((_834[0] * ((1.0 - attrs.barycentrics.x) - attrs.barycentrics.y)) + (_834[1] * attrs.barycentrics.x)) + (_834[2] * attrs.barycentrics.y);
	                _836 = dot(_4504 - _4386, _823);
	                _837 = _4504;
	                break;
	            } while(false);
	            if (_4442_ladder_break)
	            {
	                break;
	            }
	            _838++;
	            continue;
	        }
	        if (!(_836 > 0.00999999977648258209228515625))
	        {
	            _837 = vec3(3.4028234663852885981170418348452e+38);
	        }
	        _780 = _797;
	        _779 = _796;
	        _778 = _795;
	        _777 = _794;
	        _776 = _793;
	        _775 = _792;
	        _774 = _791;
	        _773 = _790;
	        _772 = _789;
	        _771 = _837;
	        _770 = _788;
	    }
	    else
	    {
	        _780 = vec3(0.5);
	        _779 = 0.0;
	        _778 = 0.039999999105930328369140625;
	        _777 = vec2(0.5);
	        _776 = vec3(0.0);
	        _775 = 0.0;
	        _774 = vec3(0.0, 0.0, 1.0);
	        _773 = vec3(0.0, 0.0, 1.0);
	        _772 = vec3(0.0, 0.0, 1.0);
	        _771 = vec3(0.0);
	        _770 = false;
	    }
	    payload.nInstance = int(uint(gl_InstanceID));
	    payload.flHitT = gl_RayTmaxEXT;
	    payload.vFaceNormalWs = _772;
	    payload.vInterpolatedNormalWs = _773;
	    payload.vSmoothPositionWs = _771;
	    payload.bFlippedNormal = _770;
	    f16vec3 _4545 = f16vec3(vec3(0.0));
	    payload.material = MaterialDataMinimal_t(_4545, float16_t(0.0), f16vec3(vec3(1.0, 0.0, 1.0)), float16_t(1.0), _4545, float16_t(0.040008544921875), 0u, f16vec4(ivec4(0)));
	    payload.material.vNormalWs = f16vec3(_774);
	    payload.material.vAlbedo = f16vec3(_780);
	    f16vec3 _4554 = f16vec3(_776);
	    payload.material.vEmissive = _4554;
	    payload.material.vEmissive = _4554 + f16vec3(_780 * _775);
	    payload.material.flReflectance = float16_t(_778);
	    payload.material.flMetalness = float16_t(_779);
	    payload.material.flRoughness = float16_t(_777.x);
	}
	
	
	// ---------  SPIRV -> HLSL end  --------- 
	
	
	
	BoolAttribute(BindlessResources, true);
	IntAttribute(RayTypeCount, 2);
	IntAttribute(TexCoordScaleByModelU, g_nScaleTexCoordUByModelScaleAxis-1);
	IntAttribute(TexCoordScaleByModelV, g_nScaleTexCoordVByModelScaleAxis-1);
	IntAttribute(TexCoordScaleByModelUOrigin, g_nScaleTexCoordUByModelScaleOrigin);
	IntAttribute(TexCoordScaleByModelVOrigin, g_nScaleTexCoordVByModelScaleOrigin);
	IntAttribute(TexCoord2ScaleByModelU, g_nScaleTexCoord2UByModelScaleAxis-1);
	IntAttribute(TexCoord2ScaleByModelV, g_nScaleTexCoord2VByModelScaleAxis-1);
	IntAttribute(TexCoord2ScaleByModelUOrigin, g_nScaleTexCoord2UByModelScaleOrigin);
	IntAttribute(TexCoord2ScaleByModelVOrigin, g_nScaleTexCoord2VByModelScaleOrigin);
	BoolAttribute(CanBatchWithDynamicShaderConstants, true);
	BoolAttribute(AllowBackfaceCulling, F_RENDER_BACKFACES ? 0 : 1);
	BoolAttribute(WriteDepthBeforeAlphaBlending, F_WRITE_DEPTH_BEFORE_ALPHA_BLENDING ? 1 : 0);
	BoolAttribute(PerVertexLighting, (F_USE_STATUS_EFFECTS_PROXY || F_UNLIT || F_USE_NPR_LIGHTING || F_CLOAK || F_ADVANCED_TRANSLUCENCY) ? 0 : 1);
	BoolAttribute(ForwardLayerOnly, F_USE_NPR_LIGHTING || F_USE_STATUS_EFFECTS_PROXY || F_UNLIT || F_SHEEN || F_CLOAK || F_GLASS || F_TRANSLUCENT);
	BoolAttribute(SupportsAggregateInstancing, (F_USE_STATUS_EFFECTS_PROXY || F_TRANSLUCENT || F_CLOAK) ? 0 : 1);
	BoolAttribute(UseShadowFastPath, (!F_JITTER_VERTICES && !F_ALPHA_TEST) ? 1 : 0);
	BoolAttribute(NprLitOutline, (F_USE_NPR_LIGHTING && !(F_DISABLE_NPR_OUTLINE || F_TRANSLUCENT || F_UNLIT || F_CLOAK || F_GLASS) && !F_SOLID_COLOR_OUTLINE) ? 1 : 0);
	BoolAttribute(NprSolidOutline, (F_USE_NPR_LIGHTING && !(F_DISABLE_NPR_OUTLINE || F_TRANSLUCENT || F_UNLIT || F_CLOAK || F_GLASS) && F_SOLID_COLOR_OUTLINE) ? 1 : 0);
	BoolAttribute(UseStatusEffectsProxy, F_USE_STATUS_EFFECTS_PROXY ? 1 : 0);
	BoolAttribute(HideInMirrors, g_bHideInMirrors1);
	BoolAttribute(MirrorOnly, g_bMirrorOnly1);
	
}
