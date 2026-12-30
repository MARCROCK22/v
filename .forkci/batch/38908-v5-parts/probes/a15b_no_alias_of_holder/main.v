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

fn local[X](x X) string {
	h := Holder[Id]{
		value: 1
	}
	return X.name + ' ' + h.name() + ' ' + h.names(x)
}

fn param[X](h Holder[Id], x X) string {
	return h.name() + ' ' + h.names(x)
}

fn main() {
	println(local('a'))
	println(param(Holder[Id]{}, 'a'))
}
