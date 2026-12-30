import mid

struct Box[T] {
	k int = 9
	a T
}

const fixed = Box[int]{
	a: 7
}

fn f() string {
	return fixed.a.str()
}

fn main() {
	println(f())
	m := mid.text()
	if m is string {
		println(m)
	}
}
