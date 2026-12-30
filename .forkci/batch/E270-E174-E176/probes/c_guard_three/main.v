fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run() {
	ready := false
	if maybe == none {
		println('none')
	} else if ready {
		println('ready')
	} else if v := maybe {
		println(v + 1)
	}
}

fn main() {
	run()
}
