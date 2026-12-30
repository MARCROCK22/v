import mid

struct Box[T] {
	q T
}


fn main() {
	b := Box[int]{ q: 3 }
	println(mid.list(b)[0].q)
	println(mid.own())
}
