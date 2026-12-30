import mid

struct Box[T] {
	q T
}


fn main() {
	b := Box[int]{ q: 3 }
	println(mid.wrap(b).v.q)
	println(mid.own())
}
