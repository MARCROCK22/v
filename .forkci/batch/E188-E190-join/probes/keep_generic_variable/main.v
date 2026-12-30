import other

struct Box[T] {
	q T
}

fn run[T](x T) {
	_ := x
	mut b := other.make(3)
	b = other.make(4)
	println(b.a)
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	run(1)
	run('a')
}
