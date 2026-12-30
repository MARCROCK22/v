struct Holder {
	n int
}

fn (a Holder) == (b Holder) bool {
	n := a.n
	same := fn [n] (other int) bool {
		return n == other
	}
	return same(b.n)
}

fn main() {
	println(Holder{1} in [Holder{1}])
	println(Holder{1} in [Holder{2}])
}
