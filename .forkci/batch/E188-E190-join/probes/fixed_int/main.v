import mid

struct Box[T] {
	q T
}


fn main() {
	b := Box[int]{ q: 3 }
	println(mid.fixed(b)[1].q)
	println(mid.own())
}
