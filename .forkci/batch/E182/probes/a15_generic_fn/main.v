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

fn whole[X](h X) string {
	return h.name() + ' ' + h.names(true)
}

fn held[T](h Holder[T]) string {
	return T.name + ' ' + h.name() + ' ' + h.names(true)
}

fn local[X](x X) string {
	h := IdHolder{
		value: 1
	}
	return X.name + ' ' + h.name() + ' ' + h.names(x)
}

fn main() {
	h := IdHolder{
		value: 1
	}
	println(whole(h))
	println(held(h))
	println(held[Id](h))
	println(local('a'))
}
