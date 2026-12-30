import maker

struct Box[T] {
	v T
	t string
}

fn f() string {
	b := &Box[int]{ v: 4, t: 'a' }
	return '${b.v} ${b.t}'
}

fn main() {
	println(f())
	println(maker.get())
}
