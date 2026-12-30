fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x == none || x < 3 {
		println('small')
	} else {
		println(x)
	}
}

fn main() {
	run()
}
