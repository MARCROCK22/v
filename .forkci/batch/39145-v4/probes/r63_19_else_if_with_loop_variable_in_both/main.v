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
	$for field in Point.fields {
		if _, b := find(field.name.replace(field.name, '')) {
			println(b)
		} else if _, b := find(field.name) {
			println(b)
		}
	}
}
