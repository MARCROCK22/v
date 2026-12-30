fn get() ?int {
	return 5
}

const maybe = get()

fn main() {
	if maybe != none {
		println(maybe + 1)
	}
}
