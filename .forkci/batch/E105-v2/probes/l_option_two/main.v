fn get(n int) ?int {
	return n
}

fn run(a ?int, b ?int) {
	if a != none && b != none && a + b == 12 {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run(get(5), get(7))
}
