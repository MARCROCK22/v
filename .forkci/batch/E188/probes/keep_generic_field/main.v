import other

struct Box[T] {
	q T
}

fn run[T](x T) {
	_ := x
	println(other.hold(3).b.a)
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	run(1)
	run('a')
}
