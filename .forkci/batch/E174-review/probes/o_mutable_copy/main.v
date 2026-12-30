fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		mut y := x
		y++
		println(y)
		println(x)
	}
}

fn main() {
	run()
}
