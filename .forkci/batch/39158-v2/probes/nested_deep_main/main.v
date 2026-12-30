import other

struct Box[T] {
	q T
}

fn main() {
	println(other.list())
	println(other.table())
	println(other.twice[int](7))
	println(Box[int]{ q: 1 }.q)
}
