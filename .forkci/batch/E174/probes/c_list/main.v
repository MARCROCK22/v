fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		list := [x, 7]
		println(list)
	}
}

fn main() {
	run()
}
