struct Point {
	x int
}

fn list(mut a []string) bool {
	a << 'b'
	return a.str() == '${a}'
}

fn dict(mut m map[string]int) bool {
	m['b'] = 2
	return m.str() == '${m}'
}

fn point(mut p Point) bool {
	p = Point{
		x: 2
	}
	return p.str() == '${p}'
}

fn main() {
	mut a := ['a']
	mut m := {
		'a': 1
	}
	mut p := Point{}
	println(list(mut a))
	println(dict(mut m))
	println(point(mut p))
}
