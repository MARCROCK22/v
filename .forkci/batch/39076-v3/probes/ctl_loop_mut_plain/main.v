fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run(o ?int) {
	mut all := [o]
	for mut x in all {
		if x != none {
			show(x)
			x = none
		}
		println(kind(x))
	}
}

fn main() {
	run(?int(3))
}
