import shapes

fn main() {
	limit := shapes.Shape(shapes.Square{})
	if limit is shapes.Square {
		w := shapes.Wide{}
		no_value := w.l == unsafe { nil }
		println('${w.a.n} ${w.b.n} ${w.c[0].n} ${int(w.d)} ${w.e.len} ${w.f} ${w.g} ${w.h} ${w.k} ${no_value} ${w.m}')
		println((w.i or { panic('none') }).n)
		println((w.j['k'] or { panic('none') }).n)
		println(w.shape is shapes.Circle)
	}
}
