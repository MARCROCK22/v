struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) by_value[U](u U) string {
	return '${h.value}/${u} ${T.name},${U.name}'
}

fn (h &Holder[T]) by_ref[U](u U) string {
	return '${h.value}/${u} ${T.name},${U.name}'
}

fn (mut h Holder[T]) by_mut[U](v T, u U) string {
	h.value = v
	return '${h.value}/${u} ${T.name},${U.name}'
}

type IntHolder = Holder[int]

struct Outer[T] {
	IntHolder
	extra T
}

struct Plain {
	IntHolder
}

struct Top {
	Plain
}

fn main() {
	mut o := Outer[string]{}
	println(o.by_mut(4, 'a'))
	println(o.by_ref('b'))
	println(o.by_value(1.5))
	println(o.by_mut[string](5, 'a'))
	mut p := Top{}
	println(p.by_mut(6, 'a'))
	println(p.by_ref[string]('b'))
	println(p.by_value(1.5))
	println('${o.value} ${p.value}')
}
