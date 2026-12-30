fn show[T](x T) {
	println('${T.name}: ${x}')
}

type Sum = int | string

struct Val {
	s Sum
}

fn run(h Val) {
	if h.s is int {
		show(h.s)
	}
}

fn main() {
	run(Val{
			s: 3
		})
}
