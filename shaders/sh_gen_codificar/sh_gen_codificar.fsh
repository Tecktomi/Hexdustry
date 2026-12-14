precision highp float;
varying vec2 v_vTexcoord;
uniform vec2 u_dims;
uniform vec2 u_texel;

float leer(vec2 p)
{
	return floor(texture2D(gm_BaseTexture, (p + 0.5) * u_texel).r * 255.0 + 0.5);
}

bool dentro(vec2 p)
{
	return p.x >= 0.0 && p.y >= 0.0 && p.x < u_dims.x && p.y < u_dims.y;
}

vec2 desfase(int j, float m)
{
	if (j == 0)
		return vec2(m, -1.0);
	if (j == 1)
		return vec2(0.0, -2.0);
	if (j == 2)
		return vec2(m - 1.0, -1.0);
	if (j == 3)
		return vec2(m - 1.0, 1.0);
	if (j == 4)
		return vec2(0.0, 2.0);
	return vec2(m, 1.0);
}

vec4 salida(float t)
{
	return vec4(t / 255.0, t / 255.0, t / 255.0, 1.0);
}

uniform float u_canal;

float hexc(float h)
{
	return (h < 10.0 ? 48.0 + h : 55.0 + h) / 255.0;
}

void main()
{
	vec2 o = floor(v_vTexcoord * u_dims);
	float celda = floor(o.x / 6.0);
	float k = o.x - 6.0 * celda;
	if (k < 0.0)
	{
		celda -= 1.0;
		k += 6.0;
	}
	if (k >= 6.0)
	{
		celda += 1.0;
		k -= 6.0;
	}
	vec4 cc = floor(texture2D(gm_BaseTexture, (vec2(o.y, celda) + 0.5) * u_texel) * 255.0 + 0.5);
	float v = u_canal < 0.5 ? cc.r : (u_canal < 1.5 ? cc.g : cc.b);
	float b5 = 0.0;
	float b6 = 0.0;
	float b7 = 0.0;
	if (v > 0.0)
	{
		float e = 0.0;
		float pot = 1.0;
		for (int i = 1; i < 8; i++)
			if (v >= pot * 2.0)
			{
				pot *= 2.0;
				e += 1.0;
			}
		float mant = (v / pot - 1.0) * 4096.0;
		float ex = 1023.0 + e;
		b7 = floor(ex / 16.0);
		b6 = mod(ex, 16.0) * 16.0 + floor(mant / 256.0);
		b5 = mod(mant, 256.0);
	}
	vec4 c = vec4(48.0 / 255.0);
	if (k == 4.0)
		c = vec4(48.0 / 255.0, 48.0 / 255.0, hexc(floor(b5 / 16.0)), hexc(mod(b5, 16.0)));
	else if (k == 5.0)
		c = vec4(hexc(floor(b6 / 16.0)), hexc(mod(b6, 16.0)), hexc(floor(b7 / 16.0)), hexc(mod(b7, 16.0)));
	gl_FragColor = c;
}
