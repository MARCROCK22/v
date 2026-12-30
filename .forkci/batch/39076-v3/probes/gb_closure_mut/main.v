fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run[T](o ?T) {
	mut x := o
	g := fn [mut x] [T] () {
		if x != none {
			show(x)
			x = none
		}
		println(kind(x))
	}
	g()
}

fn main() {
	run(?int(3))
}
