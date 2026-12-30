fn show[T](x T) {
	println('${T.name}: ${x}')
}

type Sum = int | string

struct Val {
	s Sum
}

fn run(h Val) {
	match h.s {
		int { show(h.s) }
		string {}
	}
}

fn main() {
	run(Val{
			s: 3
		})
}
