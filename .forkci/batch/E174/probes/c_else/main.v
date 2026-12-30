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
	} else {
		println(x * 2)
	}
}

fn main() {
	run()
}
