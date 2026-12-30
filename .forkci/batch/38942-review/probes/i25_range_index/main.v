struct Tensor {
	n int
}

fn (t Tensor) [] (part SliceIndex) int {
	return if part.is_range { t.n + part.low } else { t.n }
}

struct Holder {
	tensor Tensor
}

fn (a Holder) == (b Holder) bool {
	return a.tensor[1..2] == b.tensor[1..2]
}

fn main() {
	a := Holder{Tensor{1}}
	println(a in [Holder{Tensor{1}}])
	println(a in [Holder{Tensor{2}}])
}
