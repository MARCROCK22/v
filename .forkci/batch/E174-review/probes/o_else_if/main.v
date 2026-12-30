fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x == none {
		println('none')
	} else if x > 3 {
		println(x + 1)
	}
}

fn main() {
	run()
}
