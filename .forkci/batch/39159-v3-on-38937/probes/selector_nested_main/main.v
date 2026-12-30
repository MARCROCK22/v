import maker

struct Box[T] {
	v T
	t string
}

fn f() string {
	return Box[Box[int]]{ v: Box[int]{ v: 4, t: 'i' }, t: 'a' }.t
}

fn main() {
	println(f())
	println(maker.get())
}
