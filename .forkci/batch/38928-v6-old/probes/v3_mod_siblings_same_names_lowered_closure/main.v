import shapes

struct Config {
	z string = 'mine'
}

enum Mode {
	x
	y
}

const limit = 'mine'

fn compute() string {
	return 'mine'
}

type Shape = int | string

fn main() {
	w := shapes.Wide{}
	no_value := w.l == unsafe { nil }
	println('${w.a.n} ${w.b.n} ${w.c[0].n} ${int(w.d)} ${w.e.len} ${w.f} ${w.g} ${w.h} ${w.k} ${no_value} ${w.m}')
	println((w.i or { panic('none') }).n)
	println((w.j['k'] or { panic('none') }).n)
	println(w.shape is shapes.Circle)
	println(Config{}.z + limit + compute() + int(Mode.y).str())
	println(Shape{} is int)
}
