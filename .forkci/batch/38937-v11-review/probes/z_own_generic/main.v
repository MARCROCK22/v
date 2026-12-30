pub struct Pair[T] {
pub:
	a T
	n int = 3
}

pub struct Box {
pub mut:
	k int
	v []Pair[int] = []Pair[int]{len: 2}
}

fn main() {
	mut b := Box{}
	println(b.v[1].n)
}
