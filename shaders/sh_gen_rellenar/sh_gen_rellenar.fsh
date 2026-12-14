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

uniform float u_dat1;
uniform float u_dat2;

void main()
{
	vec2 p = floor(v_vTexcoord * u_dims);
	float t = leer(p);
	if (t == u_dat1)
	{
		float m = mod(p.y, 2.0);
		bool lleno = true;
		for (int j = 0; j < 6; j++)
		{
			vec2 q = p + desfase(j, m);
			if (dentro(q))
			{
				float v = leer(q);
				if (v != u_dat1 && v != u_dat2)
					lleno = false;
			}
		}
		if (lleno)
			t = u_dat2;
	}
	gl_FragColor = salida(t);
}
