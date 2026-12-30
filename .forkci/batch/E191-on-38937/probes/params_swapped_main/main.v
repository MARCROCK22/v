import other

struct Box[B, A] {
	a A
	b B
	l []A
	r []B
}

fn main() {
	println(other.f())
	mine := Box[int, string]{
		a: 'm'
	}
	println(mine.a)
}
