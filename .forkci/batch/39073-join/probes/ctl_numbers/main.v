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
	mut o := ?[]int([1])
	if o != none {
		o[0] += 10
		println(o[0])
	}
	mut s := ?[]string(['a'])
	if s != none {
		s[0] += 'b'
		println(s[0])
	}
	mut m := ?map[string]int({
			'a': 1
		})
	if m != none {
		m['a'] += 4
		println(m['a'])
	}
}
