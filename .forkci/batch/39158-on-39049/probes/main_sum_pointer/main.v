import mid

struct Box[T] {
	k int = 9
	a T
}

fn f() string {
	b := &Box[int]{
		a: 2
	}
	return (b.k + b.a).str()
}

fn main() {
	println(f())
	m := mid.text()
	if m is string {
		println(m)
	}
}
