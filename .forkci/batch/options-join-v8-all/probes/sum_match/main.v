struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type Value = []Vec | map[string]Vec | int

fn main() {
	mut v := Value([Vec{1}])
	match mut v {
		[]Vec {
			v[0] += Vec{10}
			println(v[0].x)
		}
		else {}
	}
}
