struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type Value = []Vec | map[string]Vec | int

fn main() {
	mut v := Value({
		'a': Vec{1}
	})
	if mut v is map[string]Vec {
		v['a'] += Vec{10}
		println(v['a'].x)
	}
}
