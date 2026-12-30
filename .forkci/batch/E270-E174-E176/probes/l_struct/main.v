struct Point {
	x int
}

fn find(n int) ?Point {
	if n == 0 {
		return none
	}
	return Point{n}
}

fn run(maybe ?Point) {
	if maybe == none {
		println('none')
	} else if v := maybe {
		println(v.x)
	}
}

fn main() {
	run(find(5))
}
