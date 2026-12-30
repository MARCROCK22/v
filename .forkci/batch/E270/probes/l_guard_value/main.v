fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(maybe ?int) {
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
	run(find(5))
}
