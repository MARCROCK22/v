// vtest vflags: -autofree
// `println(same(Id(2)))` must use the `str` method of the alias `Id`, as without -autofree.
import os

type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type Ids = []int

fn (i Ids) str() string {
	return 'Ids ${i.len}'
}

type Plain = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn same[T](x T) T {
	return x
}

fn test_printed_generic_call() {
	mut capture := os.stdio_capture() or { panic(err) }
	println(same(Id(2)))
	println(Holder[Id]{3}.get())
	println(Holder[Id]{
		value: 4
	}.get())
	println(same(same(Id(5))))
	println(same(Tag('t')))
	println(same(Ids([1, 2])))
	println(same(Plain(6)))
	println(same(7))
	eprintln(same(Id(8)))
	out, err := capture.finish()
	assert out.join('') == 'Id(2)\nId(3)\nId(4)\nId(5)\n#t\nIds 2\n6\n7\n'
	assert err.join('') == 'Id(8)\n'
}
