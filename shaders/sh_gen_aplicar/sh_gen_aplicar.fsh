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

uniform sampler2D u_mascara;
uniform vec2 u_texel_mascara;
uniform float u_dat1;
uniform float u_filtro;
uniform float u_invertir;

void main()
{
	vec2 p = floor(v_vTexcoord * u_dims);
	float t = leer(p);
	float k = floor(texture2D(u_mascara, (p + 0.5) * u_texel_mascara).r * 255.0 + 0.5);
	if (u_invertir > 0.5)
		k = 1.0 - k;
	if (k > 0.5 && (u_filtro < 0.0 || t == u_filtro))
		t = u_dat1;
	gl_FragColor = salida(t);
}
