import mid

struct Box[T] {
	k int = 9
	a T
}

struct G[T] {
	b Box[T]
}

fn f() string {
	return G[int]{}.b.k.str()
}

fn main() {
	println(f())
	m := mid.text()
	if m is string {
		println(m)
	}
}
