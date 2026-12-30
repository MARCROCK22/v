import shapes

struct Sq {
	n int
}

fn (s Sq) pair() (shapes.Big, int) {
	return shapes.Big{s.n}, 2
}

fn main() {
	println(shapes.sum(Sq{3}))
}
