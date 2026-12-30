import other

struct Crate[T] {
	r int = 5
	q T
}

fn main() {
	println(other.zero[Crate[int]]().r)
	println(other.g())
}
