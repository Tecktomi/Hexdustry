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

uniform sampler2D u_campo;
uniform sampler2D u_maxtex;
uniform vec2 u_texel_campo;
uniform float u_dat1;
uniform float u_dat3;
uniform float u_filtro;

float q3(vec4 c)
{
	c = floor(c * 255.0 + 0.5);
	return c.r * 65536.0 + c.g * 256.0 + c.b;
}

void main()
{
	vec2 p = floor(v_vTexcoord * u_dims);
	float t = leer(p);
	float q = q3(texture2D(u_campo, (p + 0.5) * u_texel_campo));
	float m = q3(texture2D(u_maxtex, vec2(0.5, 0.5)));
	float qh = floor(q / 1024.0);
	float ah = 100.0 * qh;
	float al = 100.0 * (q - 1024.0 * qh);
	float c = floor(al / 1024.0);
	ah += c;
	al -= 1024.0 * c;
	float mh = floor(m / 1024.0);
	float bh = u_dat3 * mh;
	float bl = u_dat3 * (m - 1024.0 * mh);
	c = floor(bl / 1024.0);
	bh += c;
	bl -= 1024.0 * c;
	if ((ah < bh || (ah == bh && al < bl)) && (u_filtro < 0.0 || t == u_filtro))
		t = u_dat1;
	gl_FragColor = salida(t);
}
