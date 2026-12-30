fn get() ?int {
	return 5
}

fn run(maybe ?int) {
	if maybe != none && maybe > 3 {
		println(maybe)
	}
}

fn main() {
	run(get())
}
