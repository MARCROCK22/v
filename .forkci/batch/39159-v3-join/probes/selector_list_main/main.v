import maker

struct Item {
	n int = 3
}

struct Box[T] {
	v T
	t string
}

fn f() string {
	return Box[[]Item]{ v: [Item{ n: 4 }], t: 'a' }.t
}

fn main() {
	println(f())
	println(maker.get())
}
