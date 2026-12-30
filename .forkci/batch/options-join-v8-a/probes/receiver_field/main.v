fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

struct Box[T] {
	o ?[]T
}

fn (b Box[T]) run() {
	if b.o != none {
		show(b.o.len)
	}
}

fn main() {
	Box[int]{
		o: [1, 2]
	}.run()
}
