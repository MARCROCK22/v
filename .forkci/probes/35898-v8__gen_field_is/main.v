import other
import value { Value }

struct G[T] {
	t T
	r Value   = Value{}
	l []Value = []Value{len: 1, init: Value{}}
}

fn main() {
	other.touch()
	g := G[int]{}
	println('${g.r is int} ${value.name(g.r)}')
	h := G[int]{
		r: Value('x')
	}
	println('${h.r is int} ${value.name(h.r)}')
	println('${g.l[0] is int} ${value.name(g.l[0])}')
	match g.r {
		int { println('int') }
		string { println('string') }
	}
}
