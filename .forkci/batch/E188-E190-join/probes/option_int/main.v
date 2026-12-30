import mid

struct Box[T] {
	q T
}


fn main() {
	b := Box[int]{ q: 3 }
	println((mid.opt(b) or { panic('') }).q)
	println(mid.own())
}
