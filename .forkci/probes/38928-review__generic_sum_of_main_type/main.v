import shapes

struct Circle {
	z string = 'mine'
}

struct Mine {
	o shapes.Opt[Circle] = shapes.Opt[Circle]{}
}

struct Page {
	mine Mine
	gen  shapes.GenOpt[Circle]
}

fn main() {
	p := Page{}
	println(p.mine.o is Circle)
	println(p.gen.o is Circle)
	if p.gen.o is Circle {
		println(p.gen.o.z)
	}
	println(shapes.GenOpt[Circle]{}.o is Circle)
}
