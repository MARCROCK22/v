struct Measure {
	parts map[string]f32
	list  []f32
	one   f32
}

fn make() map[string]f32 {
	return {
		'a': f32(0.1)
	}
}

// V shows the f32 values of a map like f64 values.
fn main() {
	m := make()
	println(m)
	println('${m} ${m['a']}')
	println(Measure{ parts: m, list: [f32(0.1)], one: 0.1 })
	println({
		'a': [f32(0.1), 2.5]
	})
	println({
		'a': {
			'b': f32(-0.3)
		}
	})
	mut big := map[string]f32{}
	big['a'] = f32(1e20)
	big['b'] = f32(1e-7)
	big['c'] = f32(3)
	println(big)
}
