fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Plain {
	o ?int
}

fn run(h Plain) {
	if h.o != none {
		show(h.o)
	}
}

fn main() {
	run(Plain{
			o: 3
		})
}
