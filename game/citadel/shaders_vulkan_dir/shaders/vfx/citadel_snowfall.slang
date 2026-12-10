//=================================================================================================
// Reconstructed with Source 2 Viewer - https://valveresourceformat.github.io
//=================================================================================================
HEADER
{
	Description = "Seasonal snowfall";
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
	Feature( F_FLAKE_STENCIL, 0..1, "Flake Stencil" );
}

COMMON
{
	#include "system.fxc"
}

struct VS_INPUT
{
	float3 vPositionOs : POSITION0  < Semantic( PosXyz ); >;                                      
};

VS
{
	StaticCombo( S_FLAKE_STENCIL, F_FLAKE_STENCIL );
	StaticCombo( S_SHADER_QUALITY, 0..1 );
	DynamicCombo( D_OUTPUT_MOTION_VECTORS, 0..1 );
	DynamicCombo( D_SUPPRESS_OUTLINE, 0..1 );
	DynamicComboRule( Allow1( D_OUTPUT_MOTION_VECTORS, D_SUPPRESS_OUTLINE ) );
	
	StructuredBuffer g_SnowfallColumns < Attribute("SnowfallColumns"); >;
	float g_flSnowfallFrameTime < Attribute("SnowfallFrameTime"); UiType(Slider); >;
	[[layer_constant]] ExternalDescriptorSet g_globalLateBoundBindlessSet < Source(ExternalDescSet); Attribute("g_globalLateBoundBindlessSet"); >;
	[[layer_constant]] ExternalDescriptorSet g_lightBinnerGpuSet < Source(ExternalDescSet); Attribute("g_lightBinnerGpuSet"); >;
	float4x4 g_mWorldToSnowOcclusion < Attribute("g_mWorldToSnowOcclusion"); >;
	int g_nSnowfallColumnCount < Attribute("SnowfallColumnCount"); UiType(Slider); >;
	Texture2D g_tSnowOcclusionDepth < Attribute("SnowOcclusionDepth"); SrgbRead(false); >;
	float3 g_vSnowOcclusionParams < Attribute("g_vSnowOcclusionParams"); UiType(VectorText); >;
	
	// Fall
	float g_flCellSize < Default(32); Range(4, 512); UiType(Slider); UiGroup("Fall,20 / Density,10 / 10"); >;
	float g_flFallSpeed < Default(40); Range(1, 1000); UiType(Slider); UiGroup("Fall,20 / Motion,20 / 10"); >;
	float g_flFallSpeedVariation < Default(0.25); Range(0, 0.9); UiType(Slider); UiGroup("Fall,20 / Motion,20 / 20"); >;
	float g_flFlakeSpacing < Default(64); Range(4, 1024); UiType(Slider); UiGroup("Fall,20 / Density,10 / 20"); >;
	float2 g_vWind < Default(8); Range2(-500, -500, 500, 500); UiType(VectorText); UiGroup("Fall,20 / Motion,20 / 30"); >;
	float g_flNearClip < Range(0, 4096); UiType(Slider); UiGroup("Fall,20 / Density,10 / 40"); >;
	float g_flSway < Default(6); Range(0, 64); UiType(Slider); UiGroup("Fall,20 / Motion,20 / 40"); >;
	float g_flFarClip < Default(1200); Range(64, 8192); UiType(Slider); UiGroup("Fall,20 / Density,10 / 50"); >;
	float g_flSwayFrequency < Default(0.3); Range(0, 4); UiType(Slider); UiGroup("Fall,20 / Motion,20 / 50"); >;
	
	// Flake
	float g_flFlakeNormalUp < Default(0.5); UiType(Slider); UiGroup("Flake,10 / Shading,20 / 30"); >;
	float g_flFlakeRadius < Default(0.75); Range(0.05, 8); UiType(Slider); UiGroup("Flake,10 / Shape,10 / 30"); >;
	float g_flFlakeSpin < Default(0.5); Range(0, 8); UiType(Slider); UiGroup("Flake,10 / Stencil,30 / 30"); UiVisibility(F_FLAKE_STENCIL); >;
	float g_flFlakeRadiusVariation < Default(0.5); Range(0, 0.95); UiType(Slider); UiGroup("Flake,10 / Shape,10 / 40"); >;
	
	// SPIR-V reflection failed for backend HLSL:
	// cbuffer ID 5618 (name: _Globals_), member index 12 (name: g_vWind) cannot be expressed with either HLSL packing layout or packoffset.
	//
	// Re-attempting reflection with the GLSL backend.
	
	// Source 2 Viewer - https://valveresourceformat.github.io
	// SPIR-V source, GLSL reflection with SPIRV-Cross by KhronosGroup
	
	#version 460
	#extension GL_EXT_scalar_block_layout : require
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
	
	struct _1013
	{
	    int _m0;
	    ivec2 _m1;
	};
	
	bool _5;
	uvec3 _6;
	
	struct _1755
	{
	    mat4 _m0;
	    float _m1;
	    vec2 _m2;
	    float _m3;
	    vec4 _m4;
	    vec3 _m5;
	    vec3 _m6;
	    vec3 _m7;
	};
	
	layout(set = 0) uniform _1755 PerViewConstantBuffer_t;
	
	struct _1939
	{
	    mat4 g_mWorldToSnowOcclusion;
	    vec3 g_vSnowOcclusionParams;
	    int g_nSnowfallColumnCount;
	    float g_flFlakeRadius;
	    float g_flFlakeRadiusVariation;
	    float g_flFlakeNormalUp;
	    float g_flCellSize;
	    float g_flFlakeSpacing;
	    float g_flNearClip;
	    float g_flFarClip;
	    float g_flFallSpeed;
	    float g_flFallSpeedVariation;
	    vec2 g_vWind;
	    float g_flSway;
	    float g_flSwayFrequency;
	};
	
	layout(set = 0) uniform _1939 _Globals_;
	
	layout(set = 0, binding = 55, scalar) readonly buffer g_SnowfallColumns
	{
	    _1013 _m0[];
	} g_SnowfallColumns_1;
	
	layout(set = 0, binding = 54) uniform texture2D g_tSnowOcclusionDepth;
	layout(set = 0, binding = 27) uniform samplerShadow AddressU_Clamp_AddressV_Clamp_ComparisonFunc_GreaterEqual_Filter_ComparisonMinMagMipLinear;
	
	layout(location = 0) out vec2 output_0;
	layout(location = 1) flat out vec3 output_1;
	layout(location = 0) in vec3 vPositionOs;
	
	void main()
	{
	    do
	    {
	        int _22047 = gl_InstanceIndex - gl_BaseInstance;
	        uint _24513 = uint(_22047);
	        uint _18697 = uint(_Globals_.g_nSnowfallColumnCount) - 1u;
	        uint _16208;
	        _16208 = 0u;
	        uint _15452;
	        uint _7289;
	        uint _13155 = _18697;
	        SPIRV_CROSS_LOOP
	        for (;;)
	        {
	            if (!(_16208 < _13155))
	            {
	                break;
	            }
	            uint _12435 = ((_16208 + _13155) + 1u) / 2u;
	            bool _19851 = uint(g_SnowfallColumns_1._m0[_12435]._m0) <= _24513;
	            if (_19851)
	            {
	                _7289 = _13155;
	            }
	            else
	            {
	                _7289 = _12435 - 1u;
	            }
	            _15452 = _19851 ? _12435 : _16208;
	            _13155 = _7289;
	            _16208 = _15452;
	            continue;
	        }
	        float _12599;
	        vec2 _21101 = _Globals_.g_vWind * PerViewConstantBuffer_t._m1;
	        ivec2 _3278 = ivec2(floor((PerViewConstantBuffer_t._m5.xy - _21101) / vec2(_Globals_.g_flCellSize))) + g_SnowfallColumns_1._m0[_16208]._m1;
	        vec2 _14143 = vec2(_3278) + vec2(0.5);
	        vec2 _24452 = (_14143 * _Globals_.g_flCellSize) + _21101;
	        vec2 _3581 = _24452 - PerViewConstantBuffer_t._m5.xy;
	        float _8578 = 0.5 * _Globals_.g_flCellSize;
	        bool _10593;
	        vec2 _11673;
	        do
	        {
	            vec2 _22599 = max(abs(_3581) - vec2(_8578), vec2(0.0));
	            _12599 = _Globals_.g_flFarClip;
	            float _8260 = (_12599 * _12599) - dot(_22599, _22599);
	            if (_8260 <= 0.0)
	            {
	                _11673 = vec2(0.0);
	                _10593 = false;
	                break;
	            }
	            vec2 _13156;
	            _13156 = vec2(-1.0, 1.0) * sqrt(_8260);
	            int _8087;
	            bool _13174;
	            vec2 _14382;
	            bool _16054;
	            int _16209 = 0;
	            SPIRV_CROSS_UNROLL
	            for (;;)
	            {
	                if (!(_16209 < 4))
	                {
	                    _13174 = _5;
	                    _16054 = false;
	                    break;
	                }
	                vec3 _6622 = PerViewConstantBuffer_t._m0[3].xyz + (PerViewConstantBuffer_t._m0[_16209 >> 1].xyz * (((_16209 & 1) != 0) ? (-1.0) : 1.0));
	                float _11122 = dot(_6622.xy, _3581) + ((abs(_6622.x) + abs(_6622.y)) * _8578);
	                float _10182 = _6622.z;
	                if (_10182 > 0.0)
	                {
	                    vec2 _6458 = _13156;
	                    _6458.x = max(_13156.x, (-_11122) / _10182);
	                    _14382 = _6458;
	                }
	                else
	                {
	                    vec2 _12501;
	                    if (_10182 < 0.0)
	                    {
	                        vec2 _13231 = _13156;
	                        _13231.y = min(_13156.y, (-_11122) / _10182);
	                        _12501 = _13231;
	                    }
	                    else
	                    {
	                        if (_11122 < 0.0)
	                        {
	                            _13174 = false;
	                            _16054 = true;
	                            break;
	                        }
	                        _12501 = _13156;
	                    }
	                    _14382 = _12501;
	                }
	                _8087 = _16209 + 1;
	                _13156 = _14382;
	                _16209 = _8087;
	                continue;
	            }
	            if (_16054)
	            {
	                _11673 = _13156;
	                _10593 = _13174;
	                break;
	            }
	            _11673 = _13156;
	            _10593 = _13156.x <= _13156.y;
	            break;
	        } while(false);
	        if (!_10593)
	        {
	            output_0 = vec2(0.0);
	            output_1 = vec3(0.0);
	            gl_Position = vec4(2.0, -2.0, 2.0, 1.0);
	            break;
	        }
	        int _15370 = _3278.x;
	        int _13228 = _3278.y;
	        uvec3 _16765 = (uvec3(ivec3(_15370, _13228, 1374496523)) * uvec3(1664525u)) + uvec3(1013904223u);
	        uint _9762 = _16765.y;
	        uint _22261 = _16765.z;
	        uint _16272 = _16765.x + (_9762 * _22261);
	        uint _24675 = _9762 + (_22261 * _16272);
	        uvec3 _18731 = uvec3(_16272, _24675, _22261 + (_16272 * _24675));
	        uvec3 _14317 = _18731 ^ (_18731 >> uvec3(16u));
	        uint _21164 = _14317.y;
	        uint _14446 = _14317.z;
	        uint _24998 = _14317.x + (_21164 * _14446);
	        uvec3 _25194;
	        _25194.x = _24998;
	        _25194.y = _21164 + (_14446 * _24998);
	        vec3 _20411 = vec3(_25194 >> uvec3(8u)) * 5.9604644775390625e-08;
	        float _21851 = _20411.x;
	        float _19529 = (_Globals_.g_flFallSpeed * (1.0 + (_Globals_.g_flFallSpeedVariation * ((_20411.y * 2.0) - 1.0)))) * PerViewConstantBuffer_t._m1;
	        int _4285 = int(floor((((PerViewConstantBuffer_t._m5.z + _11673.x) + _19529) / _Globals_.g_flFlakeSpacing) - _21851)) + (_22047 - g_SnowfallColumns_1._m0[_16208]._m0);
	        float _12973 = (_Globals_.g_flFlakeSpacing * (float(_4285) + _21851)) - _19529;
	        vec3 _5695 = vec3(_24452, _12973);
	        float _3915 = 0.707199990749359130859375 * _Globals_.g_flCellSize;
	        float _18669 = length(_5695 - PerViewConstantBuffer_t._m5);
	        bool _12885;
	        if ((_12973 - PerViewConstantBuffer_t._m5.z) > _11673.y)
	        {
	            _12885 = true;
	        }
	        else
	        {
	            _12885 = _18669 > (_12599 + _3915);
	        }
	        bool _12886;
	        if (_12885)
	        {
	            _12886 = true;
	        }
	        else
	        {
	            _12886 = _18669 < (_Globals_.g_flNearClip - _3915);
	        }
	        bool _12887;
	        if (_12886)
	        {
	            _12887 = true;
	        }
	        else
	        {
	            vec4 _20663 = (vec4(_5695.xyz, 1.0) + (PerViewConstantBuffer_t._m4 * 1.0)).xyzw * PerViewConstantBuffer_t._m0;
	            float _24596 = _20663.w;
	            bool _12502;
	            if (_24596 <= 0.0)
	            {
	                _12502 = true;
	            }
	            else
	            {
	                _12502 = any(greaterThan(abs(_20663.xy), vec2(_24596) + (vec2(abs(dot(PerViewConstantBuffer_t._m0[0].xyz, cross(PerViewConstantBuffer_t._m7, PerViewConstantBuffer_t._m6))), abs(dot(PerViewConstantBuffer_t._m0[1].xyz, PerViewConstantBuffer_t._m6))) * _3915)));
	            }
	            _12887 = _12502;
	        }
	        if (_12887)
	        {
	            output_0 = vec2(0.0);
	            output_1 = vec3(0.0);
	            gl_Position = vec4(2.0, -2.0, 2.0, 1.0);
	            break;
	        }
	        float _6655 = min(_Globals_.g_flSway, 0.25 * _Globals_.g_flCellSize);
	        uvec3 _16766 = (uvec3(ivec3(_15370 ^ 739982445, _13228, _4285)) * uvec3(1664525u)) + uvec3(1013904223u);
	        uint _9763 = _16766.y;
	        uint _22262 = _16766.z;
	        uint _16273 = _16766.x + (_9763 * _22262);
	        uint _24676 = _9763 + (_22262 * _16273);
	        uvec3 _18732 = uvec3(_16273, _24676, _22262 + (_16273 * _24676));
	        uvec3 _14318 = _18732 ^ (_18732 >> uvec3(16u));
	        uint _21165 = _14318.y;
	        uint _14447 = _14318.z;
	        uint _16274 = _14318.x + (_21165 * _14447);
	        uint _24677 = _21165 + (_14447 * _16274);
	        vec3 _19222 = vec3(uvec3(_16274, _24677, _14447 + (_16274 * _24677)) >> uvec3(8u)) * 5.9604644775390625e-08;
	        uvec3 _16767 = (uvec3(ivec3(_15370 ^ 695872825, _13228, _4285)) * uvec3(1664525u)) + uvec3(1013904223u);
	        uint _9764 = _16767.y;
	        uint _22263 = _16767.z;
	        uint _16275 = _16767.x + (_9764 * _22263);
	        uint _24678 = _9764 + (_22263 * _16275);
	        uvec3 _18733 = uvec3(_16275, _24678, _22263 + (_16275 * _24678));
	        uvec3 _14319 = _18733 ^ (_18733 >> uvec3(16u));
	        uint _21166 = _14319.y;
	        uint _14448 = _14319.z;
	        uint _16276 = _14319.x + (_21166 * _14448);
	        uint _24679 = _21166 + (_14448 * _16276);
	        vec3 _22799 = vec3(uvec3(_16276, _24679, _14448 + (_16276 * _24679)) >> uvec3(8u)) * 5.9604644775390625e-08;
	        float _20224 = (6.283185482025146484375 * _Globals_.g_flSwayFrequency) * (0.75 + (0.5 * _19222.z));
	        vec2 _19463 = _22799.xy * 6.283185482025146484375;
	        float _12168 = _19463.x;
	        float _14595 = _19463.y;
	        vec3 _11053 = vec3((((_14143 + (((_19222.xy * 2.0) - vec2(1.0)) * max(0.5 - ((_6655 + _Globals_.g_flFlakeRadius) / _Globals_.g_flCellSize), 0.0))) * _Globals_.g_flCellSize) + _21101) + (vec2((0.60000002384185791015625 * sin((_20224 * PerViewConstantBuffer_t._m1) + _12168)) + (0.4000000059604644775390625 * sin(((2.2999999523162841796875 * _20224) * PerViewConstantBuffer_t._m1) + _14595)), (0.60000002384185791015625 * sin(((1.2999999523162841796875 * _20224) * PerViewConstantBuffer_t._m1) + _14595)) + (0.4000000059604644775390625 * sin(((1.89999997615814208984375 * _20224) * PerViewConstantBuffer_t._m1) + _12168))) * _6655), _12973);
	        float _19171 = _Globals_.g_flFlakeRadius * (1.0 - (_Globals_.g_flFlakeRadiusVariation * _22799.z));
	        vec3 _21004 = _11053 - PerViewConstantBuffer_t._m5;
	        float _21726 = length(_21004);
	        bool _12888;
	        if (_21726 > _12599)
	        {
	            _12888 = true;
	        }
	        else
	        {
	            _12888 = _21726 < _Globals_.g_flNearClip;
	        }
	        bool _12889;
	        if (_12888)
	        {
	            _12889 = true;
	        }
	        else
	        {
	            _12889 = dot(_21004, PerViewConstantBuffer_t._m7) <= PerViewConstantBuffer_t._m3;
	        }
	        bool _12890;
	        if (_12889)
	        {
	            _12890 = true;
	        }
	        else
	        {
	            bool _12503;
	            do
	            {
	                vec4 _15003 = vec4(_11053, 1.0) * _Globals_.g_mWorldToSnowOcclusion;
	                float _12714 = _15003.z;
	                vec3 _16862 = vec3((_15003.xy * vec2(0.5, -0.5)) + vec2(0.5), _12714);
	                vec2 _18661 = _16862.xy;
	                if (any(notEqual(saturate(_18661), _18661)))
	                {
	                    _12503 = true;
	                    break;
	                }
	                if (_12714 > 1.0)
	                {
	                    _12503 = false;
	                    break;
	                }
	                if (_12714 < 0.0)
	                {
	                    _12503 = true;
	                    break;
	                }
	                _12503 = textureLod(sampler2DShadow(g_tSnowOcclusionDepth, AddressU_Clamp_AddressV_Clamp_ComparisonFunc_GreaterEqual_Filter_ComparisonMinMagMipLinear), vec3(_16862.xy, _12714 + _Globals_.g_vSnowOcclusionParams.x), 0.0) < 0.5;
	                break;
	            } while(false);
	            _12890 = _12503;
	        }
	        if (_12890)
	        {
	            output_0 = vec2(0.0);
	            output_1 = vec3(0.0);
	            gl_Position = vec4(2.0, -2.0, 2.0, 1.0);
	            break;
	        }
	        bool _11402;
	        vec3 _13136;
	        vec2 _14842;
	        do
	        {
	            float _13827 = dot(_21004, PerViewConstantBuffer_t._m7) / (PerViewConstantBuffer_t._m2.y * abs(dot(PerViewConstantBuffer_t._m0[1].xyz, PerViewConstantBuffer_t._m6)));
	            bool _18416 = _19171 < _13827;
	            if (_18416)
	            {
	                float _15515 = _19171 / _13827;
	                if ((_15515 * _15515) <= _22799.x)
	                {
	                    _13136 = vec3(0.0);
	                    _14842 = vPositionOs.xy;
	                    _11402 = false;
	                    break;
	                }
	            }
	            else
	            {
	            }
	            _13136 = _11053 + (((cross(PerViewConstantBuffer_t._m7, PerViewConstantBuffer_t._m6) * vPositionOs.x) + (PerViewConstantBuffer_t._m6 * vPositionOs.y)) * (_18416 ? _13827 : _19171));
	            _14842 = mix(vPositionOs.xy, vec2(0.0), bvec2(_18416));
	            _11402 = true;
	            break;
	        } while(false);
	        if (!_11402)
	        {
	            output_0 = _14842;
	            output_1 = vec3(0.0);
	            gl_Position = vec4(2.0, -2.0, 2.0, 1.0);
	            break;
	        }
	        vec4 _8383 = (vec4(_13136.xyz, 1.0) + (PerViewConstantBuffer_t._m4 * 1.0)).xyzw * PerViewConstantBuffer_t._m0;
	        output_0 = _14842;
	        output_1 = normalize(mix(normalize(PerViewConstantBuffer_t._m5 - _11053), vec3(0.0, 0.0, 1.0), vec3(_Globals_.g_flFlakeNormalUp)));
	        _8383.y = -_8383.y;
	        gl_Position = _8383;
	        break;
	    } while(false);
	}
	
	
	// ---------  SPIRV -> HLSL end  --------- 
	
	
	
	BoolAttribute(environmentmapped, true);
	BoolAttribute(environmentmappeddynamic, true);
	
}

PS
{
	StaticCombo( S_FLAKE_STENCIL, F_FLAKE_STENCIL );
	StaticCombo( S_SHADER_QUALITY, 0..1 );
	DynamicCombo( D_OUTPUT_MOTION_VECTORS, 0..1 );
	DynamicCombo( D_SUPPRESS_OUTLINE, 0..1 );
	DynamicComboRule( Allow1( D_OUTPUT_MOTION_VECTORS, D_SUPPRESS_OUTLINE ) );
	
	RenderState(StencilRef, 8);
	RenderState(StencilRef, 12);
	[[layer_constant]] ExternalDescriptorSet g_globalLateBoundBindlessSet < Source(ExternalDescSet); Attribute("g_globalLateBoundBindlessSet"); >;
	[[layer_constant]] ExternalDescriptorSet g_lightBinnerGpuSet < Source(ExternalDescSet); Attribute("g_lightBinnerGpuSet"); >;
	Texture2D g_tFlakeStencil < Channel(R, Box(TextureFlakeStencil), Linear); OutputFormat(ATI1N); SrgbRead(false); >;
	float3 g_vFlakeColorLinear < UiType(VectorText); Expression(SrgbGammaToLinear(g_vFlakeColor)); >;
	
	// Flake
	CreateInputTexture2D(TextureFlakeStencil, Linear, 8, "", "_mask", "Flake,10 / Stencil,30 / 10", Default4(1, 0, 0, 0));
	float3 g_vFlakeColor < Default3(0.98, 0.98, 0.98); UiType(Color); UiGroup("Flake,10 / Shading,20 / 10"); >;
	float g_flFlakeRoughness < Default(0.8); UiType(Slider); UiGroup("Flake,10 / Shading,20 / 20"); >;
	float g_flFlakeStencilAlphaTest < Default(0.5); UiType(Slider); UiGroup("Flake,10 / Stencil,30 / 20"); UiVisibility(F_FLAKE_STENCIL); >;
	
	
	// Variant parameters
	RenderState(StencilRef, 8);
	RenderState(StencilRef, 12);
	
	// SPIR-V reflection failed for backend HLSL:
	// cbuffer ID 5618 (name: _Globals_), member index 0 (name: g_vFlakeColorLinear) cannot be expressed with either HLSL packing layout or packoffset.
	//
	// Re-attempting reflection with the GLSL backend.
	
	// Source 2 Viewer - https://valveresourceformat.github.io
	// SPIR-V source, GLSL reflection with SPIRV-Cross by KhronosGroup
	
	#version 460
	
	struct _1022
	{
	    vec3 g_vFlakeColorLinear;
	    float g_flFlakeRoughness;
	};
	
	layout(set = 1) uniform _1022 _Globals_;
	
	layout(location = 0) in vec2 input_0;
	layout(location = 1) flat in vec3 input_1;
	layout(location = 0) out vec4 output_0;
	layout(location = 1) out vec4 output_1;
	layout(location = 2) out vec4 output_2;
	
	void main()
	{
	    if (dot(input_0, input_0) >= 1.0)
	    {
	        discard;
	    }
	    output_0 = vec4((input_1.xyz * 0.5) + vec3(0.5), 0.0);
	    output_1 = vec4(_Globals_.g_vFlakeColorLinear, 0.0);
	    output_2 = vec4(_Globals_.g_flFlakeRoughness, 0.0, 0.0, 0.0);
	}
	
	
	// ---------  SPIRV -> HLSL end  --------- 
	
	
	
	BoolAttribute(environmentmapped, true);
	BoolAttribute(environmentmappeddynamic, true);
	
}
