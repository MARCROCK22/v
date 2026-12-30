import other
import mid
import value

fn main() {
	other.touch()
	g := mid.G[int]{
		t: 1
	}
	o := g.o or { value.Value('none') }
	println('${g.i.n} ${o is int} ${value.name(o)} ${g.m.len} ${g.d} ${g.c} ${g.b.k} ${g.f(value.Value('x'))} ${g.p.n}')
}
