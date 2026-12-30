fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	if x != none {
		list := [x, 7]
		println(list)
	}
}

fn main() {
	run(get(5))
}
