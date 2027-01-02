// The text of both zeros, infinities and large values in the g format.
import math

fn main() {
	for x in [0.0, -0.0, 1.0, -3.0, 100.0, 1234567.0, 1e20, 0.5, 0.00001, 1.0e6, 999999.5, math.inf(1),
		math.nan(), 1e-310] {
		println('${x.strg()} ${f32(x).strg()} ${x:g} ${x:G} ${f32(x):g}')
	}
}
