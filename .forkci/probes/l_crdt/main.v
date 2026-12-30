import datatypes
import datatypes.crdt

struct App {
	s datatypes.Set[int]
	d crdt.Dot
}

fn main() {
	mut p := datatypes.Set[int]{}
	mut q := datatypes.Set[int]{}
	p.add(1)
	q.add(1)
	// USED: _ = p == q && crdt.Dot{'a', 1} == crdt.Dot{'b', 1}
	x, y := App{p, crdt.Dot{'a', 1}}, App{q, crdt.Dot{'a', 1}}
	$for f in App.fields {
		r0 := x.$(f.name) == y.$(f.name)
		println('${f.name} ${r0}')
	}
}
