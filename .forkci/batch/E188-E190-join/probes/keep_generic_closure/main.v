import other

struct Box[T] {
	q T
}

fn run[T](x T) {
	_ := x
	b := other.make(3)
	f := fn [b] () int {
		return b.a
	}
	println(f())
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	run(1)
	run('a')
}
