import maker

struct Box[T] {
	k int = 9
	a T
}

fn f() string {
	return (Box[int]{ a: 1 } == Box[int]{ a: 1 }).str()
}

fn main() {
	println(f())
	println(maker.get().v)
}
