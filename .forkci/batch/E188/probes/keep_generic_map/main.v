import other

struct Box[T] {
	q T
}

fn run[T](x T) {
	_ := x
	m := {
		1: other.make(3)
	}
	println(m[1].a)
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	run(1)
	run('a')
}
