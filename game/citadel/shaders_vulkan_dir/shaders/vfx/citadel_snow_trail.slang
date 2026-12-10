//=================================================================================================
// Reconstructed with Source 2 Viewer - https://valveresourceformat.github.io
//=================================================================================================
HEADER
{
	Description = "Snow trail press";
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
	Feature( F_SNOW_TRAIL_REBASE, 0..1, "Snow Trail" );
}

COMMON
{
	#include "system.fxc"
}

struct VS_INPUT
{
	float3 vPositionPs     : POSITION0  < Semantic( PosXyz ); >;                                  
	float4 vWorldXyForward : TEXCOORD0  < Semantic( None ); >;                                    
	float4 vSegmentXy      : TEXCOORD1  < Semantic( None ); >;                                    
	float4 vSegmentZ       : TEXCOORD2  < Semantic( None ); >;                                    
	float4 vHalfSize       : TEXCOORD3  < Semantic( None ); >;                                    
};

VS
{
	
	// Source 2 Viewer - https://valveresourceformat.github.io
	// SPIR-V source, HLSL reflection with SPIRV-Cross by KhronosGroup
	
	static float4 gl_Position;
	static float3 vPositionPs;
	static float4 vWorldXyForward;
	static float4 vSegmentXy;
	static float4 vSegmentZ;
	static float4 vHalfSize;
	static float2 output_0;
	static float2 output_1;
	static float4 output_2;
	static float4 output_3;
	static float4 output_4;
	
	struct VS_INPUT
	{
	    float3 vPositionPs : POSITION0;
	    float4 vWorldXyForward : TEXCOORD0;
	    float4 vSegmentXy : TEXCOORD1;
	    float4 vSegmentZ : TEXCOORD2;
	    float4 vHalfSize : TEXCOORD3;
	};
	
	struct PS_INPUT
	{
	    float2 output_0 : TEXCOORD0;
	    nointerpolation float2 output_1 : TEXCOORD1;
	    nointerpolation float4 output_2 : TEXCOORD2;
	    nointerpolation float4 output_3 : TEXCOORD3;
	    nointerpolation float4 output_4 : TEXCOORD4;
	    float4 gl_Position : SV_Position;
	};
	
	void MainVs_inner()
	{
	    float4 _18518 = float4(vPositionPs.xyz, 1.0f);
	    output_0 = vWorldXyForward.xy;
	    output_1 = vWorldXyForward.zw;
	    output_2 = vSegmentXy;
	    output_3 = vSegmentZ;
	    output_4 = vHalfSize;
	    _18518.y = -vPositionPs.y;
	    gl_Position = _18518;
	}
	
	PS_INPUT MainVs(VS_INPUT stage_input)
	{
	    vPositionPs = stage_input.vPositionPs;
	    vWorldXyForward = stage_input.vWorldXyForward;
	    vSegmentXy = stage_input.vSegmentXy;
	    vSegmentZ = stage_input.vSegmentZ;
	    vHalfSize = stage_input.vHalfSize;
	    MainVs_inner();
	    PS_INPUT stage_output;
	    stage_output.gl_Position = gl_Position;
	    stage_output.output_0 = output_0;
	    stage_output.output_1 = output_1;
	    stage_output.output_2 = output_2;
	    stage_output.output_3 = output_3;
	    stage_output.output_4 = output_4;
	    return stage_output;
	}
	
	// ---------  SPIRV -> HLSL end  --------- 
	
	
}

PS
{
	StaticCombo( S_SNOW_TRAIL_REBASE, F_SNOW_TRAIL_REBASE );
	
	float g_flSnowOcclusionResolution < Attribute("g_flSnowOcclusionResolution"); UiType(Slider); >;
	float g_flSnowTrailCoverHeight < Attribute("g_flSnowTrailCoverHeight"); UiType(Slider); >;
	float g_flSnowTrailCoverReach < Attribute("g_flSnowTrailCoverReach"); UiType(Slider); >;
	float g_flSnowTrailRebase < Attribute("g_flSnowTrailRebase"); UiType(Slider); >;
	Texture2D g_tSnowOcclusionDepth < Attribute("SnowOcclusionDepth"); SrgbRead(false); >;
	Texture2D g_tSnowStencil < Attribute("SnowStencil"); SrgbRead(false); >;
	float4 g_vSnowTrailTimeParams < Attribute("g_vSnowTrailTimeParams"); UiType(VectorText); >;
	float4 g_vSnowTrailWindow < Attribute("g_vSnowTrailWindow"); UiType(VectorText); >;
	float4 g_vSnowTrailWorldToOcclusionX < Attribute("g_vSnowTrailWorldToOcclusionX"); UiType(VectorText); >;
	float4 g_vSnowTrailWorldToOcclusionY < Attribute("g_vSnowTrailWorldToOcclusionY"); UiType(VectorText); >;
	float4 g_vSnowTrailWorldToOcclusionZ < Attribute("g_vSnowTrailWorldToOcclusionZ"); UiType(VectorText); >;
	
	// SPIR-V reflection failed for backend HLSL:
	// cbuffer ID 5618 (name: _Globals_), member index 1 (name: g_vSnowTrailWorldToOcclusionX) cannot be expressed with either HLSL packing layout or packoffset.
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
	
	struct _1531
	{
	    vec4 g_vSnowTrailTimeParams;
	    vec4 g_vSnowTrailWorldToOcclusionX;
	    vec4 g_vSnowTrailWorldToOcclusionY;
	    vec4 g_vSnowTrailWorldToOcclusionZ;
	    float g_flSnowOcclusionResolution;
	    vec4 g_vSnowTrailWindow;
	    float g_flSnowTrailCoverHeight;
	    float g_flSnowTrailCoverReach;
	};
	
	layout(set = 1) uniform _1531 _Globals_;
	
	layout(set = 1, binding = 31) uniform texture2D g_tSnowStencil;
	layout(set = 1, binding = 14) uniform sampler AddressU_Clamp_AddressV_Clamp_Filter_MinMagLinearMipPoint;
	layout(set = 1, binding = 30) uniform texture2D g_tSnowOcclusionDepth;
	
	layout(location = 0) in vec2 input_0;
	layout(location = 2) flat in vec4 input_2;
	layout(location = 1) flat in vec2 input_1;
	layout(location = 4) flat in vec4 input_4;
	layout(location = 3) flat in vec4 input_3;
	layout(location = 0) out float output_0;
	
	void main()
	{
	    bool _12885;
	    if (any(lessThan(input_0, _Globals_.g_vSnowTrailWindow.xy)))
	    {
	        _12885 = true;
	    }
	    else
	    {
	        _12885 = any(greaterThanEqual(input_0, _Globals_.g_vSnowTrailWindow.zw));
	    }
	    if (_12885)
	    {
	        discard;
	    }
	    vec2 _5205 = input_2.zw - input_2.xy;
	    float _8962 = saturate(dot(input_0 - input_2.xy, _5205) / max(dot(_5205, _5205), 9.9999997473787516355514526367188e-05));
	    vec2 _4961 = input_0 - (input_2.xy + (_5205 * _8962));
	    vec2 _4360 = vec2(0.5) + vec2(dot(_4961, vec2(input_1.y, -input_1.x)) / (2.0 * input_4.x), (-dot(_4961, input_1)) / (2.0 * input_4.y));
	    bool _12886;
	    if (any(lessThan(_4360, vec2(0.0))))
	    {
	        _12886 = true;
	    }
	    else
	    {
	        _12886 = any(greaterThan(_4360, vec2(1.0)));
	    }
	    if (_12886)
	    {
	        discard;
	    }
	    vec4 _3300 = textureLod(sampler2D(g_tSnowStencil, AddressU_Clamp_AddressV_Clamp_Filter_MinMagLinearMipPoint), _4360, 0.0);
	    float _18299 = _3300.x;
	    float _4978 = mix(input_3.x, input_3.y, _8962) + dot(input_4.zw, _4961);
	    float _18908 = dot(_Globals_.g_vSnowTrailWorldToOcclusionZ, vec4(input_0, _4978 + _Globals_.g_flSnowTrailCoverHeight, 1.0));
	    vec4 _17874 = vec4(input_0, _4978, 1.0);
	    ivec2 _24171 = ivec2(int(_Globals_.g_flSnowOcclusionResolution) - 1);
	    vec4 _21464 = texelFetch(g_tSnowOcclusionDepth, ivec3(clamp(ivec2(((vec2(dot(_Globals_.g_vSnowTrailWorldToOcclusionX, _17874), dot(_Globals_.g_vSnowTrailWorldToOcclusionY, _17874)) * vec2(0.5, -0.5)) + vec2(0.5)) * _Globals_.g_flSnowOcclusionResolution), ivec2(0), _24171), 0).xy, 0);
	    float _19293 = _21464.x;
	    float _19648;
	    SPIRV_CROSS_BRANCH
	    if (_19293 > _18908)
	    {
	        float _12697 = dot(_Globals_.g_vSnowTrailWorldToOcclusionZ, _17874);
	        float _16324;
	        _16324 = _19293;
	        int _4299;
	        float _13137;
	        float _16325;
	        float _13136 = 1000000015047466219876688855040.0;
	        int _17017 = -1;
	        SPIRV_CROSS_UNROLL
	        for (;;)
	        {
	            if (!(_17017 <= 1))
	            {
	                break;
	            }
	            _13137 = _16324;
	            _16325 = _13136;
	            int _4298;
	            float _10913;
	            float _17551;
	            int _17018 = -1;
	            SPIRV_CROSS_UNROLL
	            for (;;)
	            {
	                if (!(_17018 <= 1))
	                {
	                    break;
	                }
	                bool _12887;
	                if (_17018 != 0)
	                {
	                    _12887 = true;
	                }
	                else
	                {
	                    _12887 = _17017 != 0;
	                }
	                if (_12887)
	                {
	                    vec4 _8027 = vec4(input_0 + (vec2(float(_17018), float(_17017)) * _Globals_.g_flSnowTrailCoverReach), _4978, 1.0);
	                    vec4 _20419 = texelFetch(g_tSnowOcclusionDepth, ivec3(clamp(ivec2(((vec2(dot(_Globals_.g_vSnowTrailWorldToOcclusionX, _8027), dot(_Globals_.g_vSnowTrailWorldToOcclusionY, _8027)) * vec2(0.5, -0.5)) + vec2(0.5)) * _Globals_.g_flSnowOcclusionResolution), ivec2(0), _24171), 0).xy, 0);
	                    float _24347 = _20419.x;
	                    float _6622 = abs(_24347 - _12697);
	                    bool _24840;
	                    if (_24347 <= _18908)
	                    {
	                        _24840 = _6622 < _16325;
	                    }
	                    else
	                    {
	                        _24840 = false;
	                    }
	                    _10913 = _24840 ? _24347 : _13137;
	                    _17551 = _24840 ? _6622 : _16325;
	                }
	                else
	                {
	                    _10913 = _13137;
	                    _17551 = _16325;
	                }
	                _4298 = _17018 + 1;
	                _13137 = _10913;
	                _16325 = _17551;
	                _17018 = _4298;
	                continue;
	            }
	            _4299 = _17017 + 1;
	            _13136 = _16325;
	            _16324 = _13137;
	            _17017 = _4299;
	            continue;
	        }
	        if (_16324 > _18908)
	        {
	            discard;
	        }
	        _19648 = _16324;
	    }
	    else
	    {
	        _19648 = _19293;
	    }
	    float _3678 = (_19648 - dot(_Globals_.g_vSnowTrailWorldToOcclusionZ.xyw, vec3(input_0, 1.0))) / _Globals_.g_vSnowTrailWorldToOcclusionZ.z;
	    bool _16116 = input_3.w > 0.5;
	    float _21709;
	    SPIRV_CROSS_BRANCH
	    if (_16116)
	    {
	        float _12053 = saturate(1.0 - (abs(_4978 - _3678) / max(max(abs(input_4.x), input_4.y), 1.0)));
	        if (_12053 <= 0.0)
	        {
	            discard;
	        }
	        _21709 = mix(1.0, _18299, _12053);
	    }
	    else
	    {
	        _21709 = _18299;
	    }
	    float _6788 = max((mix((_16116 ? _3678 : _4978) - input_3.z, _3678 + _Globals_.g_vSnowTrailTimeParams.w, _21709) - _3678) + _Globals_.g_vSnowTrailTimeParams.w, 0.0);
	    if (_6788 >= (2.0 * _Globals_.g_vSnowTrailTimeParams.w))
	    {
	        discard;
	    }
	    output_0 = saturate((_Globals_.g_vSnowTrailTimeParams.x - (_6788 / _Globals_.g_vSnowTrailTimeParams.y)) / _Globals_.g_vSnowTrailTimeParams.z);
	}
	
	
	// ---------  SPIRV -> HLSL end  --------- 
	
	
}
