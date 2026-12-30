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

fn local[X](x X) string {
	h := IdHolder{
		value: 1
	}
	return X.name + ' ' + h.names(true) + ' ' + h.names[bool](true)
}

fn (h IdHolder) own[X](x X) string {
	return X.name + ' ' + h.names(true) + ' ' + h.names[bool](true)
}

fn main() {
	println(local('a'))
	println(IdHolder{}.own('a'))
}
