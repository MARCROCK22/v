struct Holder[T] {
mut:
	value T
	count int
}

fn (h Holder[T]) by_value[U](u U) string {
	return '${h.value}/${u} ${T.name},${U.name}'
}

fn (h &Holder[T]) by_ref[U](u U) string {
	return '${h.value}/${u} ${T.name},${U.name}'
}

fn (mut h Holder[T]) by_mut[U](v T, u U) string {
	h.value = v
	h.count++
	return '${h.value}/${u} ${T.name},${U.name}'
}

struct Outer[T] {
	Holder[T]
	pad int
}

fn use_mut(mut o Outer[string]) {
	println(o.by_mut('m', 7))
	println(o.by_mut[bool]('n', true))
}

fn use_ref(o &Outer[string]) {
	println(o.by_ref(8))
	println(o.by_value[int](8))
}

fn main() {
	mut o := Outer[string]{
		pad: 5
		value: 'a'
	}
	println(o.by_value(1))
	println(o.by_ref(2))
	println(o.by_mut('b', 3))
	println(o.by_value[int](1))
	println(o.by_ref[int](2))
	println(o.by_mut[int]('c', 3))
	println(o.value)
	use_mut(mut o)
	use_ref(&o)
	mut p := &Outer[string]{
		value: 'p'
	}
	println(p.by_value(1))
	println(p.by_ref[int](2))
	println(p.by_mut('q', 3))
	println('${o.value} ${o.count} ${p.value} ${p.count} ${o.pad}')
}
