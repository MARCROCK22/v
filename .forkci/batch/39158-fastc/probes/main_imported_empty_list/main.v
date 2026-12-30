import maker

struct Box[T] {
	k int = 9
	a T
}

fn f() string {
	l := []Box[int]{len: 2}
	return (l[1].k + l.len).str()
}

fn main() {
	println(f())
	println(maker.get().v)
}
