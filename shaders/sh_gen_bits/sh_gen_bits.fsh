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

uniform float u_ancho;

void main()
{
	vec2 p = floor(v_vTexcoord * u_dims);
	float n = p.x * u_dims.y + p.y;
	float px = floor(n / 24.0);
	float k = n - 24.0 * px;
	if (k < 0.0)
	{
		px -= 1.0;
		k += 24.0;
	}
	if (k >= 24.0)
	{
		px += 1.0;
		k -= 24.0;
	}
	vec2 q = vec2(mod(px, u_ancho), floor(px / u_ancho));
	vec4 c = floor(texture2D(gm_BaseTexture, (q + 0.5) * u_texel) * 255.0 + 0.5);
	float canal = floor(k / 8.0);
	float pos = k - 8.0 * canal;
	float b = canal < 0.5 ? c.r : (canal < 1.5 ? c.g : c.b);
	float d = 1.0;
	for (int i = 0; i < 8; i++)
		if (float(i) < pos)
			d *= 2.0;
	gl_FragColor = salida(mod(floor(b / d), 2.0));
}
