fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn opt[T](x ?T) string {
	_ = x
	return T.name
}

fn run(o ?int) {
	g := fn [o] () {
		if o != none {
			println(opt(o))
			show(o)
		}
	}
	g()
}

fn main() {
	run(?int(3))
}
