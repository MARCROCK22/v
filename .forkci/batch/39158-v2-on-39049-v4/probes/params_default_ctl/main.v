import other

struct Crate[K] {
	q K
}

fn main() {
	println(other.f())
	println(Crate[int]{ q: 1 }.q)
}
