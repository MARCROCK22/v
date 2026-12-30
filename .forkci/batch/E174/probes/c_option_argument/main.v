fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn show(n ?int) {
	println(n or { 0 })
}

const x = get(5)

fn run() {
	if x != none {
		show(x)
	}
}

fn main() {
	run()
}
