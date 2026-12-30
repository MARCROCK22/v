struct Receiver {
	n int = 7
}

@[params]
struct Options[T] {
	value T
	n     int
}

fn (r Receiver) run[T](o Options[T]) string {
	return '${T.name} ${o.n}'
}

fn main() {
	r := Receiver{}
	println(r.run(value: 'a', n: 2))
}
