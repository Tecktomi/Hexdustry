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

float hexv(float c)
{
	c = floor(c * 255.0 + 0.5);
	return c < 58.0 ? c - 48.0 : c - 55.0;
}

void main()
{
	vec2 p = floor(v_vTexcoord * u_dims);
	vec4 p4 = texture2D(gm_BaseTexture, (vec2(6.0 * p.y + 4.0, p.x) + 0.5) * u_texel);
	vec4 p5 = texture2D(gm_BaseTexture, (vec2(6.0 * p.y + 5.0, p.x) + 0.5) * u_texel);
	float b5 = hexv(p4.b) * 16.0 + hexv(p4.a);
	float b6 = hexv(p5.r) * 16.0 + hexv(p5.g);
	float b7 = hexv(p5.b) * 16.0 + hexv(p5.a);
	float ex = mod(b7, 128.0) * 16.0 + floor(b6 / 16.0);
	float v = 0.0;
	if (ex > 0.0)
	{
		float pot = 1.0;
		for (int i = 0; i < 8; i++)
			if (float(i) < ex - 1023.0)
				pot *= 2.0;
		v = pot * (1.0 + (mod(b6, 16.0) * 256.0 + b5) / 4096.0);
	}
	gl_FragColor = salida(v);
}
