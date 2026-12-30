import mid

struct Box[T] {
	k int = 9
	a T
}

fn f() string {
	b := Box[string]{
		a: 'own'
	}
	return '${b.a} ${b.k}'
}

fn main() {
	println(f())
	m := mid.text()
	if m is string {
		println(m)
	}
}
