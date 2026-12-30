import mid

struct Box[T] {
	q T
}


fn main() {
	b := Box[int]{ q: 3 }
	println(mid.by_name(b)['a'].q)
	println(mid.own())
}
