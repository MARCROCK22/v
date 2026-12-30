import mid

struct Box[T] {
	k int = 9
	a T
}

fn f() string {
	m := {
		'x': Box[int]{
			a: 3
		}
	}
	return m['x'].a.str()
}

fn main() {
	println(f())
	m := mid.text()
	if m is string {
		println(m)
	}
}
