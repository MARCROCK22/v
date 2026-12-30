fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		x := get(0)
		println(x == none)
		println(x or { 3 })
	}
}

fn main() {
	run()
}
