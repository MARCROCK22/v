fn get() ?int {
	return 5
}

__global maybe = get()

fn main() {
	if maybe != none {
		maybe = none
	}
	println(maybe == none)
}
