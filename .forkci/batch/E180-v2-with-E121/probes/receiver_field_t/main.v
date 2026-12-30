fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

struct Box[T] {
	o ?T
}

fn (b Box[T]) run() {
	if b.o != none {
		show(b.o.size)
	}
}

fn main() {
	Box[Doc]{
		o: Doc{4, 'a', []int{}}
	}.run()
}
