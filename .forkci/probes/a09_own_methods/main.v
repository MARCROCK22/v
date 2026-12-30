type Id = int

fn (i Id) tag() string {
	return 'id-${int(i)}'
}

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

fn (h IdHolder) own() string {
	return 'own ' + h.name() + ' ' + h.get().tag()
}

fn (h IdHolder) own_with[U](_ U) string {
	return 'own ' + U.name + ' ' + h.names(true)
}

fn (h IdHolder) get2() Id {
	return h.value
}

fn main() {
	h := IdHolder{
		value: 1
	}
	println(h.own())
	println(h.own_with(1.5))
	println(h.own_with[string]('a'))
	println(h.get().tag())
	println(h.get2().tag())
	println(h.value.tag())
}
