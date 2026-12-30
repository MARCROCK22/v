import other

struct Box[T] {
	r int = 5
	q T
}

fn main() {
	println(other.zero[Box[int]]().r)
	println(other.Holder[Box[int]]{}.v.r)
	println(other.f())
}
