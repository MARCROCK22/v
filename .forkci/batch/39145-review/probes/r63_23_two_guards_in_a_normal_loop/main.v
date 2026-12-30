struct Point {
	x  int
	yy int
}

fn (p Point) one() int {
	return p.x
}

fn (p Point) two() int {
	return p.yy
}

fn first(name string) ?string {
	if name == '' {
		return none
	}
	return name
}

fn find(name string) ?(int, string) {
	if name == '' {
		return none
	}
	return name.len, name.to_upper()
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	for name in ['x', 'yy'] {
		if _, b := find(name) {
			println(b)
		}
		if _, b := find(name + 'z') {
			println(b)
		}
		b := 3
		println(b)
	}
}
