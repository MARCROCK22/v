fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		mut x := 9
		x += 1
		println(x)
	}
}

fn main() {
	run()
}
