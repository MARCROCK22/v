import other

struct Box[T] {
	q T
}

fn run[T](x T) {
	_ := x
	println(other.make(3).a)
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	run(1)
	run('a')
}
