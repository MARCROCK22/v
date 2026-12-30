import mid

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
	m := mid.text()
	if m is string {
		println(m)
	}
}
