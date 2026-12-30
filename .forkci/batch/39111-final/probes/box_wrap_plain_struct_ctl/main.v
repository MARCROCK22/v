import mid

struct Box {
	q int
}

fn main() {
	b := Box{ q: 3 }
	println(mid.wrap(b).v.q)
}
