struct Point {
	x int
}

fn find(n int) ?Point {
	if n == 0 {
		return none
	}
	return Point{n}
}

const maybe = find(5)

fn run() {
	if maybe == none {
		println('none')
	} else if v := maybe {
		println(v.x)
	}
}

fn main() {
	run()
}
