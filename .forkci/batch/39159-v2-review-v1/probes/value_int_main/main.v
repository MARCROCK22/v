import maker

struct Box[T] {
	v T
	t string
}

fn f() string {
	l := [Box[int]{ v: 4, t: 'a' }]
	b := l[0]
	return '${b.v} ${b.t}'
}

fn main() {
	println(f())
	println(maker.get())
}
