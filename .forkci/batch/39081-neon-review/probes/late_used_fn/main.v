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

fn late_show() {
	println(same(Id(9)))
	println(Holder[Id]{10}.get())
}

fn dispatch[T](x T) {
	$if T is int {
		late_show()
	}
}

fn main() {
	dispatch(1)
}
