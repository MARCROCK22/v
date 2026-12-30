type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn same[T](x T) T {
	return x
}

fn run[T](x T) []T {
	return [x, x]
}

fn main() {
	println(Holder[Id]{1}.get())
	println(same(Id(2)))
	println(run(Id(3)))
	x := run(Id(4))
	println(x)
	println(same(same(Id(5))))
	println('${same(Id(6))} ${run(Id(7))}')
}
