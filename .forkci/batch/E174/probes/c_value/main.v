fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	n := if x == none { 0 } else { x + 1 }
	println(n)
}

fn main() {
	run()
}
