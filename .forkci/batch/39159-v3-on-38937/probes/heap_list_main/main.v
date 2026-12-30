import maker

struct Item {
	n int = 3
}

struct Box[T] {
	v T
	t string
}

fn f() string {
	b := &Box[[]Item]{ v: [Item{ n: 4 }], t: 'a' }
	return '${b.v[0].n} ${b.t}'
}

fn main() {
	println(f())
	println(maker.get())
}
