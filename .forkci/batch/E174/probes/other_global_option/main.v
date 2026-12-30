fn get() ?int {
	return 5
}

__global maybe = get()

fn main() {
	if maybe != none {
		println(maybe + 1)
	}
}
