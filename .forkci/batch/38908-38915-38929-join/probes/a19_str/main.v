type Id = int

struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

type IdHolder = Holder[Id]

fn (h Holder[T]) str() string {
	return 'H(${h.value}:${T.name})'
}

fn main() {
	h := IdHolder{
		value: 1
	}
	println(h)
	println('${h}')
	println(h.str())
	println([h])
}
