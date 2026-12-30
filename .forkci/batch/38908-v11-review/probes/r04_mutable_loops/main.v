type Id = int

fn (i Id) str() string {
	return 'id' + int(i).str()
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

fn change[T](h Holder[T], other T) {
	mut xs := h.all().clone()
	for mut x in xs {
		println('mut ' + [1].map(name(x))[0])
		x = other
	}
	println(xs)
	for i, mut x in xs {
		x = h.value
		println('${i} ${x}')
	}
	println(xs)
	for x in [h.all()] {
		println(x)
	}
}

fn main() {
	change(Holder[Id]{1}, Id(2))
}
