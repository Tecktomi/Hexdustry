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

uniform sampler2D u_prev;
uniform vec2 u_texel_prev;
uniform float u_escala;
uniform float u_hay_prev;

float leerq(vec2 p)
{
	vec4 c = floor(texture2D(u_prev, (p + 0.5) * u_texel_prev) * 255.0 + 0.5);
	return c.r * 65536.0 + c.g * 256.0 + c.b;
}

void main()
{
	vec2 p = floor(v_vTexcoord * u_dims);
	float q = leer(p) * u_escala;
	if (u_hay_prev > 0.5)
	{
		vec2 ab = floor(p / 2.0);
		vec2 cd = p - 2.0 * ab;
		float m0 = leerq(ab);
		float m1 = leerq(ab + vec2(1.0, 0.0));
		float m2 = leerq(ab + vec2(0.0, 1.0));
		float m3 = leerq(ab + vec2(1.0, 1.0));
		q += 0.25 * ((2.0 - cd.y) * (m0 + m1) + cd.y * (m2 + m3) + 2.0 * (m0 + m2) + cd.x * (m1 + m3 - m0 - m2));
	}
	gl_FragColor = vec4(floor(q / 65536.0), floor(mod(q, 65536.0) / 256.0), mod(q, 256.0), 255.0) / 255.0;
}
