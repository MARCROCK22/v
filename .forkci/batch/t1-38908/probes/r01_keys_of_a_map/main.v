type Id = int

fn (i Id) str() string {
	return 'id'
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn name[U](_ U) string {
	return U.name
}

fn keys_of[T](h Holder[T], m map[T]string) {
	for key, _ in m {
		println('direct ' + h.names(key))
		println('callback ' + [1].map(h.names(key))[0])
		println('function ' + name(key))
		println('function in a callback ' + [1].map(name(key))[0])
		println('text ${key}')
	}
	for key in m.keys() {
		println('keys() ' + [1].map(h.names(key))[0])
	}
}

fn main() {
	keys_of(Holder[Id]{1}, {
		Id(7): 'a'
	})
}
