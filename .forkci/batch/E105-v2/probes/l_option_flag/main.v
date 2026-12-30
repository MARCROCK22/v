fn get(n int) ?int {
	return n
}

fn run(maybe ?int) {
	if maybe != none && maybe > 3 {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run(get(5))
}
