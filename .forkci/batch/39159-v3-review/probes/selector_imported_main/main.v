import maker
import things { Thing }

struct Box[T] {
	v T
	t string
}

fn f() string {
	return Box[Thing]{ v: Thing{ n: 4 }, t: 'a' }.t
}

fn main() {
	println(f())
	println(maker.get())
}
