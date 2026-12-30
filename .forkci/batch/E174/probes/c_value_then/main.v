fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	n := if x != none { x } else { 0 }
	println(n + 1)
}

fn main() {
	run()
}
