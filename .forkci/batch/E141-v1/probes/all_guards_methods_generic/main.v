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

fn show[T](x T) {
	$for method in T.methods {
		if _, b := find(method.name) {
			println('1 ${b}')
		}
		if _, b := find(method.name + 'z') {
			println('2 ${b}')
		} else if _, b := find(method.name) {
			println('3 ${b}')
		} else {
			b := 'else'
			println('4 ${b}')
		}
		if b := first(method.name) {
			println('5 ${b}')
		} else {
			b := 'else'
			println('6 ${b}')
		}
		if _, b := find(method.name) {
			println('7 ${b}')
			if _, c := find(b) {
				println('8 ${c}')
			}
			if _, c := find(method.name) {
				println('9 ${c}')
			}
		}
		if _, b, c := triple(method.name) {
			println('10 ${b}')
			$for inner in c.fields {
				println('11 ${inner.name}')
			}
		}
		b := 3
		println('12 ${b}')
	}
	println(x.yy)
}

fn main() {
	show(Point{})
}
