struct Vec {
	mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn (a Vec) - (b Vec) Vec {
	return Vec{a.x - b.x}
}

fn (a Vec) * (b Vec) Vec {
	return Vec{a.x * b.x}
}

fn main() {
	mut o := ?map[string]Vec({
			'a': Vec{1}
		})
	if o != none {
		o['a'] += Vec{10}
		v := o['a'] or { Vec{} }
		println(v.x)
	}
}
