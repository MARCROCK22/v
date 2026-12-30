fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run() {
	x := if maybe == none {
		-1
	} else if v := maybe {
		v + 1
	} else {
		-2
	}
	println(x)
}

fn main() {
	run()
}
