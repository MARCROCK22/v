fn get() ?int {
	return 5
}

const maybe = get()

fn run() {
	if maybe != none && maybe > 3 {
		println(maybe)
	}
}

fn main() {
	run()
}
