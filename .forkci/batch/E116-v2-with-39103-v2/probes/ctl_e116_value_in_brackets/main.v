struct Pair[A, B] {
	a A
	b B
}

fn main() {
	size := 2
	println(Pair[size, int]{1, 2}.b)
}
