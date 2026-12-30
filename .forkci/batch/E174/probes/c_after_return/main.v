fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x == none {
		return
	}
	println(x + 1)
}

fn main() {
	run()
}
