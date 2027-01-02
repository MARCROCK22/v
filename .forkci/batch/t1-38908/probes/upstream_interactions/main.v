type Id = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

type IdHolder = Holder[Id]

fn name[T](_ T) string {
	return T.name
}

fn in_generic[T](h Holder[T], u Id) string {
	mut xs := h.all()
	mut out := [h.names(u), name(xs.first()), name([1].first()), name(h.value), name(1)]
	for mut x in xs {
		out << name(x)
	}
	return out.join(' ')
}

fn main() {
	ih := IdHolder{
		value: Id(1)
	}
	f := ih.names[string]
	println(f('a'))
	println(in_generic(Holder[Id]{Id(1)}, Id(2)))
	println(in_generic(Holder[string]{'s'}, Id(2)))
}
