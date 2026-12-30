import maker

struct Box[T] {
	k int = 9
	a T
}

struct H {
	b Box[int]
}

fn f() string {
	return H{}.b.k.str()
}

fn main() {
	println(f())
	println(maker.get().v)
}
