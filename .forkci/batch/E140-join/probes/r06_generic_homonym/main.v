import lib

struct Box[T] {
	k T
	n int
}

fn main() {
	println(lib.same(Box[int]{1, 1}, Box[int]{1, 1}))
	println(lib.same(Box[int]{1, 1}, Box[int]{1, 2}))
}
