import mid

struct Box[T] {
	q T
}

struct Item {
	n int
}

fn main() {
	b := Box[Item]{ q: Item{ n: 5 } }
	println(mid.by_name(b)['a'].q.n)
	println(mid.own())
}
