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
	if name.len == 1 {
		return none
	}
	return name
}

fn find(name string) ?(int, string) {
	if name.len == 1 {
		return none
	}
	return name.len, name.to_upper()
}

fn triple(name string) ?(int, string, Point) {
	if name.len == 1 {
		return none
	}
	return name.len, name.to_upper(), Point{}
}

fn main() {
	$for item in Point.methods {
		_, b := find(item.name) or { 0, '' }
		println(b)
		if _, b := find(item.name + 'z') {
			println(b)
		}
	}
}
