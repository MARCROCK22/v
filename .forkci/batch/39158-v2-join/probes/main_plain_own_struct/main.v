import other

struct Box {
	q int = 6
}

fn main() {
	b := Box{}
	println(b.q)
	println(other.f())
}
