//=================================================================================================
// Reconstructed with Source 2 Viewer - https://valveresourceformat.github.io
//=================================================================================================
HEADER
{
	Description = "Snow mask";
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
	
	[[layer_constant]] ExternalDescriptorSet g_globalLateBoundBindlessSet < Source(ExternalDescSet); Attribute("g_globalLateBoundBindlessSet"); >;
	[[layer_constant]] ExternalDescriptorSet g_lightBinnerGpuSet < Source(ExternalDescSet); Attribute("g_lightBinnerGpuSet"); >;
	float4x4 g_mHighPrecisionWorldFromProj < Attribute("HighPrecisionWorldFromProj"); >;
	float4x4 g_mWorldToSnowOcclusion < Attribute("g_mWorldToSnowOcclusion"); >;
	Texture2D g_tGBufferFlagsAndNormals < Attribute("g_tGBufferFlagsAndNormals"); SrgbRead(false); >;
	Texture2D g_tGBufferTarget0 < Attribute("GBufferTarget0"); SrgbRead(false); >;
	Texture2D g_tGBufferTarget1 < Attribute("GBufferTarget1"); SrgbRead(false); >;
	Texture2D g_tSceneDepth < Attribute("SceneDepth"); SrgbRead(false); >;
	Texture2D g_tSnowOcclusionDepth < Attribute("SnowOcclusionDepth"); SrgbRead(false); >;
	float4 g_vPixelToProj < Attribute("PixelToProj"); UiType(VectorText); >;
	float4 g_vSlopeCos < UiType(VectorText); Expression(float4(cos(radians(g_vSlope.y)),cos(radians(g_vSlope.x)),cos(radians(g_vWallSlope.y)),cos(radians(g_vWallSlope.x)))); >;
	float3 g_vSnowOcclusionParams < Attribute("g_vSnowOcclusionParams"); UiType(VectorText); >;
	float2 g_vWallSin < UiType(VectorText); Expression(float2(sin(radians(g_vWallAngle.x)),sin(radians(max(g_vWallAngle.y,g_vWallAngle.x+.01))))); >;
	
	// Walls
	float2 g_vWallAngle < Default2(1, 2); Range2(0, 0, 45, 45); UiType(VectorText); UiGroup("Walls,20 / 10"); >;
	float2 g_vWallSlope < Default2(55, 85); Range2(0, 0, 90, 90); UiType(VectorText); UiGroup("Walls,20 / 20"); >;
	float g_flNormalDetailBoost < Default(4); Range(1, 16); UiType(Slider); UiGroup("Walls,20 / 30"); >;
	
	// Slope
	float2 g_vSlope < Default2(30, 50); Range2(0, 0, 90, 90); UiType(VectorText); UiGroup("Slope,10 / 10"); >;
	
	// SPIR-V reflection failed for backend HLSL:
	// cbuffer ID 5618 (name: _Globals_), member index 5 (name: g_vSlopeCos) cannot be expressed with either HLSL packing layout or packoffset.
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
	
	vec4 _3;
	
	struct _2013
	{
	    vec4 g_vPixelToProj;
	    mat4 g_mHighPrecisionWorldFromProj;
	    mat4 g_mWorldToSnowOcclusion;
	    vec3 g_vSnowOcclusionParams;
	    float g_flNormalDetailBoost;
	    vec4 g_vSlopeCos;
	    vec2 g_vWallSin;
	};
	
	layout(set = 1) uniform _2013 _Globals_;
	
	struct _1097
	{
	    float _m0;
	    vec3 _m1;
	    vec3 _m2;
	};
	
	layout(set = 1) uniform _1097 PerViewConstantBuffer_t;
	
	layout(set = 1, binding = 57) uniform texture2D g_tGBufferTarget1;
	layout(set = 1, binding = 58) uniform texture2D g_tSceneDepth;
	layout(set = 1, binding = 55) uniform texture2D g_tGBufferFlagsAndNormals;
	layout(set = 1, binding = 56) uniform texture2D g_tGBufferTarget0;
	layout(set = 1, binding = 54) uniform texture2D g_tSnowOcclusionDepth;
	layout(set = 1, binding = 27) uniform samplerShadow AddressU_Clamp_AddressV_Clamp_ComparisonFunc_GreaterEqual_Filter_ComparisonMinMagMipLinear;
	
	layout(location = 0) out float output_0;
	
	void main()
	{
	    ivec2 _10812 = ivec2(gl_FragCoord.xy);
	    float _6805;
	    do
	    {
	        ivec2 _13528 = ivec3(_10812, 0).xy;
	        if ((uint((texelFetch(g_tGBufferTarget1, _13528, 0).w * 255.0) + 0.5) & 10u) == 0u)
	        {
	            _6805 = 0.0;
	            break;
	        }
	        vec4 _14015 = vec4((vec2(_10812) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	        vec3 _10521 = _14015.xyz / vec3(_14015.w);
	        vec4 _22905;
	        _22905.x = _10521.x;
	        _22905.y = _10521.y;
	        _22905.z = _10521.z;
	        vec3 _13988 = ((_22905.xyz / vec3(dot(PerViewConstantBuffer_t._m2, _22905.xyz))) * (PerViewConstantBuffer_t._m0 / texelFetch(g_tSceneDepth, _13528, 0).x)) + PerViewConstantBuffer_t._m1;
	        ivec2 _8808 = _10812 + ivec2(-1, 0);
	        vec4 _8944 = vec4((vec2(_8808) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	        vec3 _10522 = _8944.xyz / vec3(_8944.w);
	        vec4 _22906;
	        _22906.x = _10522.x;
	        _22906.y = _10522.y;
	        _22906.z = _10522.z;
	        vec3 _11914 = _13988 - (((_22906.xyz / vec3(dot(PerViewConstantBuffer_t._m2, _22906.xyz))) * (PerViewConstantBuffer_t._m0 / max(texelFetch(g_tSceneDepth, ivec3(_8808, 0).xy, 0).x, 1.0000000116860974230803549289703e-07))) + PerViewConstantBuffer_t._m1);
	        ivec2 _17953 = _10812 + ivec2(1, 0);
	        vec4 _8945 = vec4((vec2(_17953) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	        vec3 _10523 = _8945.xyz / vec3(_8945.w);
	        vec4 _22907;
	        _22907.x = _10523.x;
	        _22907.y = _10523.y;
	        _22907.z = _10523.z;
	        vec3 _11915 = (((_22907.xyz / vec3(dot(PerViewConstantBuffer_t._m2, _22907.xyz))) * (PerViewConstantBuffer_t._m0 / max(texelFetch(g_tSceneDepth, ivec3(_17953, 0).xy, 0).x, 1.0000000116860974230803549289703e-07))) + PerViewConstantBuffer_t._m1) - _13988;
	        ivec2 _17954 = _10812 + ivec2(0, -1);
	        vec4 _8946 = vec4((vec2(_17954) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	        vec3 _10524 = _8946.xyz / vec3(_8946.w);
	        vec4 _22908;
	        _22908.x = _10524.x;
	        _22908.y = _10524.y;
	        _22908.z = _10524.z;
	        vec3 _11916 = _13988 - (((_22908.xyz / vec3(dot(PerViewConstantBuffer_t._m2, _22908.xyz))) * (PerViewConstantBuffer_t._m0 / max(texelFetch(g_tSceneDepth, ivec3(_17954, 0).xy, 0).x, 1.0000000116860974230803549289703e-07))) + PerViewConstantBuffer_t._m1);
	        ivec2 _17955 = _10812 + ivec2(0, 1);
	        vec4 _8947 = vec4((vec2(_17955) * _Globals_.g_vPixelToProj.xy) + _Globals_.g_vPixelToProj.zw, 1.0, 1.0) * _Globals_.g_mHighPrecisionWorldFromProj;
	        vec3 _10525 = _8947.xyz / vec3(_8947.w);
	        vec4 _22909;
	        _22909.x = _10525.x;
	        _22909.y = _10525.y;
	        _22909.z = _10525.z;
	        vec3 _9746 = (((_22909.xyz / vec3(dot(PerViewConstantBuffer_t._m2, _22909.xyz))) * (PerViewConstantBuffer_t._m0 / max(texelFetch(g_tSceneDepth, ivec3(_17955, 0).xy, 0).x, 1.0000000116860974230803549289703e-07))) + PerViewConstantBuffer_t._m1) - _13988;
	        vec3 _20013 = normalize(cross(mix(_9746, _11916, bvec3(dot(_11916, _11916) < dot(_9746, _9746))), mix(_11915, _11914, bvec3(dot(_11914, _11914) < dot(_11915, _11915)))));
	        vec3 _12904;
	        if (dot(_20013, _13988 - PerViewConstantBuffer_t._m1) > 0.0)
	        {
	            _12904 = -_20013;
	        }
	        else
	        {
	            _12904 = _20013;
	        }
	        vec3 _23047;
	        do
	        {
	            vec4 _6855 = texelFetch(g_tGBufferFlagsAndNormals, _13528, 0);
	            if (all(equal(_6855.xyz, vec3(0.0))))
	            {
	                _23047 = _12904;
	                break;
	            }
	            vec3 _12816 = normalize((_6855.xyz * 2.0) - vec3(1.0));
	            _23047 = normalize(mix(_12904, _12816, vec3(smoothstep(0.93900001049041748046875, 0.966000020503997802734375, dot(_12816, _12904)))));
	            break;
	        } while(false);
	        float _9101;
	        vec3 _19252 = normalize((texelFetch(g_tGBufferTarget0, _13528, 0).xyz * 2.0) - vec3(1.0));
	        float _21709;
	        do
	        {
	            _9101 = _23047.z;
	            vec3 _9681 = _13988 + (_23047 * (_Globals_.g_vSnowOcclusionParams.z * saturate(1.0 - _9101)));
	            vec4 _14016 = vec4(_9681, 1.0) * _Globals_.g_mWorldToSnowOcclusion;
	            vec3 _10526 = _14016.xyz / vec3(_14016.w);
	            vec4 _22910;
	            _22910.x = _10526.x;
	            _22910.y = _10526.y;
	            float _23320 = _10526.z;
	            vec3 _19850 = vec3((_22910.xy * vec2(0.5, -0.5)) + vec2(0.5), _23320);
	            vec2 _25088 = _19850.xy;
	            if (any(notEqual(saturate(_25088), _25088)))
	            {
	                _21709 = 0.0;
	                break;
	            }
	            float _24417 = _23320 + _Globals_.g_vSnowOcclusionParams.x;
	            float _23711 = saturate((_9101 - 0.300000011920928955078125) * 3.3333332538604736328125);
	            vec2 _20309;
	            if (_23711 > 0.0)
	            {
	                vec4 _8948 = vec4(_9681 + vec3(1.0, 0.0, (-_23047.x) / _9101), 1.0) * _Globals_.g_mWorldToSnowOcclusion;
	                vec3 _10527 = _8948.xyz / vec3(_8948.w);
	                vec4 _22911;
	                _22911.x = _10527.x;
	                _22911.y = _10527.y;
	                vec3 _20626 = vec3((_22911.xy * vec2(0.5, -0.5)) + vec2(0.5), _10527.z) - _19850;
	                vec4 _8949 = vec4(_9681 + vec3(0.0, 1.0, (-_23047.y) / _9101), 1.0) * _Globals_.g_mWorldToSnowOcclusion;
	                vec3 _10528 = _8949.xyz / vec3(_8949.w);
	                vec4 _22912;
	                _22912.x = _10528.x;
	                _22912.y = _10528.y;
	                vec3 _19752 = vec3((_22912.xy * vec2(0.5, -0.5)) + vec2(0.5), _10528.z) - _19850;
	                float _18452 = _20626.x;
	                float _21279 = _19752.y;
	                float _15532 = _20626.y;
	                float _23842 = _19752.x;
	                float _15699 = _20626.z;
	                float _6498 = _19752.z;
	                _20309 = vec2((_15699 * _21279) - (_6498 * _15532), (_6498 * _18452) - (_15699 * _23842)) * (_23711 / ((_18452 * _21279) - (_15532 * _23842)));
	            }
	            else
	            {
	                _20309 = vec2(0.0);
	            }
	            float _12367 = _Globals_.g_vSnowOcclusionParams.y * 0.5;
	            float _13136;
	            float _16324;
	            _13136 = 0.0;
	            _16324 = 0.0;
	            int _21567;
	            float _13137;
	            float _16325;
	            int _17017 = 0;
	            SPIRV_CROSS_UNROLL
	            for (;;)
	            {
	                if (!(_17017 < 5))
	                {
	                    break;
	                }
	                _13137 = _13136;
	                _16325 = _16324;
	                float _8410;
	                int _11496;
	                float _11933;
	                int _17018 = 0;
	                SPIRV_CROSS_UNROLL
	                for (;;)
	                {
	                    if (!(_17018 < 5))
	                    {
	                        break;
	                    }
	                    float _7425 = float(_17018) - 2.0;
	                    float _6391 = float(_17017) - 2.0;
	                    float _23216 = (3.0 - abs(_7425)) * (3.0 - abs(_6391));
	                    vec2 _17531 = vec2(_7425, _6391) * _12367;
	                    _11933 = _16325 + (textureLod(sampler2DShadow(g_tSnowOcclusionDepth, AddressU_Clamp_AddressV_Clamp_ComparisonFunc_GreaterEqual_Filter_ComparisonMinMagMipLinear), vec3((_25088 + _17531).xy, _24417 + dot(_20309, _17531)), 0.0) * _23216);
	                    _8410 = _13137 + _23216;
	                    _11496 = _17018 + 1;
	                    _13137 = _8410;
	                    _16325 = _11933;
	                    _17018 = _11496;
	                    continue;
	                }
	                _21567 = _17017 + 1;
	                _13136 = _13137;
	                _16324 = _16325;
	                _17017 = _21567;
	                continue;
	            }
	            _21709 = _16324 / _13136;
	            break;
	        } while(false);
	        float _15822;
	        do
	        {
	            float _6636 = 1.0 - smoothstep(_Globals_.g_vWallSin.x, _Globals_.g_vWallSin.y, abs(_12904.z));
	            if (_6636 <= 0.0)
	            {
	                _15822 = 0.0;
	                break;
	            }
	            _15822 = _6636 * smoothstep(_Globals_.g_vSlopeCos.z, _Globals_.g_vSlopeCos.w, normalize(_19252 + ((_19252 - (_12904 * dot(_19252, _12904))) * (_Globals_.g_flNormalDetailBoost - 1.0))).z);
	            break;
	        } while(false);
	        _6805 = _21709 * max(smoothstep(_Globals_.g_vSlopeCos.x, _Globals_.g_vSlopeCos.y, _9101), _15822);
	        break;
	    } while(false);
	    output_0 = _6805;
	}
	
	
	// ---------  SPIRV -> HLSL end  --------- 
	
	
	
	BoolAttribute(environmentmapped, true);
	BoolAttribute(environmentmappeddynamic, true);
	
}
