import maker

struct Box[T] {
	v T
	t string
}

fn f() string {
	l := [Box[Box[int]]{ v: Box[int]{ v: 4, t: 'i' }, t: 'a' }]
	b := l[0]
	return '${b.v.v} ${b.t}'
}

fn main() {
	println(f())
	println(maker.get())
}
