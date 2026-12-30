struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn main() {
	mut o := ?[]map[string]Vec([{
		'a': Vec{1}
	}])
	if o != none {
		o[0]['a'] += Vec{10}
		println(o[0]['a'].x)
	}
}
