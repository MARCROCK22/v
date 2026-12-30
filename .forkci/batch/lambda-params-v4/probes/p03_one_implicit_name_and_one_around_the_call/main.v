struct Scale {
	by int
}

fn (s Scale) of[U](value U) int {
	return s.by * int(value)
}

fn (s Scale) name[U](_ U) string {
	return U.name
}

fn kind[U](_ U) string {
	return U.name
}

fn main() {
	s := Scale{2}
	xs := [3, 1, 2]
	b := 'xyz'
	a := 'pq'
	it := 'abc'
	println(xs.sorted(|a, y| a * b.len < y * b.len))
	println(xs.sorted(|x, b| x * a.len < b * a.len))
	println(xs.sorted(|it, x| s.of(it) < s.of(x)))
	println(xs.map(|a| a + it.len))
	println(xs.map(|it| it + a.len))
	println(xs.any(|x| x == it.len))
	println('${a} ${b} ${it}')
}
