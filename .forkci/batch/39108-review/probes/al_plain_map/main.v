struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type Named = map[string]Vec

fn main() {
	mut a := Named({
		'a': Vec{1}
	})
	a['a'] += Vec{10}
	println(a['a'].x)
}
