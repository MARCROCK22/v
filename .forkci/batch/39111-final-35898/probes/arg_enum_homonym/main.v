import mid

enum Mode {
	y
	on
}

fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, mid.Mode]{ a: 1, b: mid.Mode.on }
	}
	println('${g.p.a} ${int(g.p.b) + int(Mode.on)}')
}
