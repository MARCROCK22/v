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

fn add(k int, second int) int {
	return k + second
}

fn main() {
	$for item in add.params {
		if _, b := find(item.name) {
			println('1 ${b}')
		}
		if _, b := find(item.name + 'z') {
			println('2 ${b}')
		} else if _, b := find(item.name) {
			println('3 ${b}')
		} else {
			b := 'else'
			println('4 ${b}')
		}
		if b := first(item.name) {
			println('5 ${b}')
		} else {
			b := 'else'
			println('6 ${b}')
		}
		if _, b := find(item.name) {
			println('7 ${b}')
			if _, c := find(b) {
				println('8 ${c}')
			}
			if _, c := find(item.name) {
				println('9 ${c}')
			}
		}
		if _, b, c := triple(item.name) {
			println('10 ${b}')
			$for inner in c.fields {
				println('11 ${inner.name}')
			}
		}
		b := 3
		println('12 ${b}')
	}
	println(add(1, 2))
}
