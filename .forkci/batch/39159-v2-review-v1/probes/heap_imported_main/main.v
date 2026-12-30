import maker
import things { Thing }

struct Box[T] {
	v T
	t string
}

fn f() string {
	b := &Box[Thing]{ v: Thing{ n: 4 }, t: 'a' }
	return '${b.v.n} ${b.t}'
}

fn main() {
	println(f())
	println(maker.get())
}
