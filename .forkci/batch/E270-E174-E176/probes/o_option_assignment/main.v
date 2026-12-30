fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	mut y := ?int(none)
	if x != none {
		y = x
	}
	println(y or { 0 })
}

fn main() {
	run()
}
