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

uniform float u_escala;
uniform float u_disco;
uniform vec2 u_centro;
uniform float u_med2;

float leerq(vec2 p)
{
	vec4 c = floor(texture2D(gm_BaseTexture, (p + 0.5) * u_texel) * 255.0 + 0.5);
	return c.r * 65536.0 + c.g * 256.0 + c.b;
}

bool en_disco(float d, float w)
{
	float dh = floor(d / 1024.0);
	float ah = 100.0 * dh;
	float al = 100.0 * (d - 1024.0 * dh);
	float c = floor(al / 1024.0);
	ah += c;
	al -= 1024.0 * c;
	float wh = floor(w / 1024.0);
	float wl = w - 1024.0 * wh;
	float l = wl * wl;
	float lh = floor(l / 1024.0);
	float bh = wh * wh * 1024.0 + 2.0 * wh * wl + lh;
	float bl = l - 1024.0 * lh;
	return ah < bh || (ah == bh && al <= bl);
}

float valor(vec2 o)
{
	vec2 ab = floor(o / 2.0);
	vec2 cd = o - 2.0 * ab;
	float m0 = leerq(ab);
	float m1 = leerq(ab + vec2(1.0, 0.0));
	float m2 = leerq(ab + vec2(0.0, 1.0));
	float m3 = leerq(ab + vec2(1.0, 1.0));
	float v = (2.0 - cd.y) * (m0 + m1) + cd.y * (m2 + m3) + 2.0 * (m0 + m2) + cd.x * (m1 + m3 - m0 - m2);
	if (u_disco > 0.5)
	{
		vec2 e = 2.0 * o - u_centro;
		float d = e.x * e.x + e.y * e.y;
		for (int i = 0; i < 10; i++)
			if (en_disco(d, u_med2 * float(i)))
				v += u_escala;
	}
	return v;
}

void main()
{
	vec2 p = floor(v_vTexcoord * u_dims);
	vec2 o = vec2(2.0 * p.x + mod(p.y, 2.0), p.y);
	float q = valor(o) + valor(o + vec2(1.0, 0.0)) + valor(o + vec2(0.0, 1.0)) + valor(o + vec2(1.0, 1.0));
	gl_FragColor = vec4(floor(q / 65536.0), floor(mod(q, 65536.0) / 256.0), mod(q, 256.0), 255.0) / 255.0;
}
