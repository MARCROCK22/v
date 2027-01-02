import os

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

fn main() {
	mut capture := os.stdio_capture() or { panic(err) }
	a := dump(same(Id(3)))
	b := dump(Holder[Id]{4}.get())
	_, err := capture.finish()
	for line in err.join('').split_into_lines() {
		println(line.all_after(': '))
	}
	println(a)
	println(b)
}
