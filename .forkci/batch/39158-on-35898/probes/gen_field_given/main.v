import other
import mid
import value

fn main() {
	other.touch()
	g := mid.G[int]{
		t: 1
		r: 5
		l: [value.Value(1)]
		m: {
			'a': value.Value(1)
		}
		d: value.Id(4)
		c: .blue
		b: value.Box[int]{}
		f: value.name
		p: &value.Item{}
	}
	println('${g.i.n} ${value.name(g.r)} ${value.name(g.l[0])} ${g.m.len} ${g.d} ${g.d.str()} ${g.c} ${g.b.k} ${g.f(value.Value('x'))} ${g.p.n}')
}
