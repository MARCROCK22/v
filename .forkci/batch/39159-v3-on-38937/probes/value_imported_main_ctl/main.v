import maker
import things { Thing }

struct Box[T] {
	v T
	t string
}

fn f() string {
	l := [Box[Thing]{ v: Thing{ n: 4 }, t: 'a' }]
	b := l[0]
	return '${b.v.n} ${b.t}'
}

fn main() {
	println(f())
	println(maker.get())
}
