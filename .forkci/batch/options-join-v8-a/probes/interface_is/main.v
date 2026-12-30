fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Doc {
	size int
	name string
	list []int
}

interface Animal {
	name string
}

struct Dog {
	name string
	age  int
}

fn run[T](x T, a Animal) {
	if a is Dog {
		show(a.age)
	}
	show(x)
}

fn main() {
	run(true, Dog{'rex', 3})
}
