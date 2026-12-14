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

uniform float u_liquido;
uniform float u_pared;
uniform float u_agua_salada;

float bit(float mascara, float t)
{
	float d = 1.0;
	for (int i = 0; i < 24; i++)
		if (float(i) < t)
			d *= 2.0;
	return mod(floor(mascara / d), 2.0);
}

bool interior(vec2 q)
{
	float m = mod(q.y, 2.0);
	for (int j = 0; j < 6; j++)
	{
		vec2 n = q + desfase(j, m);
		if (dentro(n) && bit(u_pared, leer(n)) < 0.5)
			return false;
	}
	return true;
}

void main()
{
	vec2 p = floor(v_vTexcoord * u_dims);
	float t = leer(p);
	float m = mod(p.y, 2.0);
	float r = 0.0;
	float g = 0.0;
	float pot = 1.0;
	if (t == u_agua_salada)
	{
		for (int j = 0; j < 6; j++)
		{
			vec2 n = p + desfase(j, m);
			if (dentro(n) && bit(u_liquido, leer(n)) < 0.5)
				r += pot;
			pot *= 2.0;
		}
	}
	else if (bit(u_pared, t) > 0.5)
	{
		float c = 0.0;
		pot = 4.0;
		for (int j = 3; j < 6; j++)
		{
			vec2 n = p + desfase(j, m);
			if (n.x >= 0.0 && n.x < u_dims.x && n.y < u_dims.y && bit(u_pared, leer(n)) < 0.5)
				c += pot;
			pot /= 2.0;
		}
		r = 7.0 - c;
		if (interior(p))
			g = 63.0;
		else
		{
			pot = 1.0;
			for (int j = 0; j < 6; j++)
			{
				vec2 n = p + desfase(j, m);
				if (dentro(n) && bit(u_pared, leer(n)) > 0.5 && interior(n))
					g += pot;
				pot *= 2.0;
			}
		}
	}
	gl_FragColor = vec4(r / 255.0, g / 255.0, 0.0, 1.0);
}
