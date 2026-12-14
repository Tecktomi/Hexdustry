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

uniform vec2 u_dims_in;

void main()
{
	vec2 p = floor(v_vTexcoord * u_dims);
	float m = 0.0;
	for (int i = 0; i < 4; i++)
		for (int j = 0; j < 4; j++)
		{
			vec2 q = 4.0 * p + vec2(float(i), float(j));
			if (q.x < u_dims_in.x && q.y < u_dims_in.y)
			{
				vec4 c = floor(texture2D(gm_BaseTexture, (q + 0.5) * u_texel) * 255.0 + 0.5);
				m = max(m, c.r * 65536.0 + c.g * 256.0 + c.b);
			}
		}
	gl_FragColor = vec4(floor(m / 65536.0), floor(mod(m, 65536.0) / 256.0), mod(m, 256.0), 255.0) / 255.0;
}
