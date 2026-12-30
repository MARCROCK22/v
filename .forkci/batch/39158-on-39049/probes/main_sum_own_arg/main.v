import mid

struct Box[T] {
	k int = 9
	a T
}

struct Item {
	n int = 3
}

fn f() string {
	b := Box[Item]{}
	return (b.a.n + b.k).str()
}

fn main() {
	println(f())
	m := mid.text()
	if m is string {
		println(m)
	}
}
