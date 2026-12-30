type Id = int

struct Holder[T] {
mut:
	value T
}

fn (h &Holder[T]) ref_name() string {
	return T.name
}

fn (mut h Holder[T]) set(v T) string {
	h.value = v
	return T.name
}

fn (mut h Holder[T]) put[U](v T, _ U) string {
	h.value = v
	return '${T.name},${U.name}'
}

fn (h &Holder[T]) ref_names[U](_ U) string {
	return '${T.name},${U.name}'
}

type IdHolder = Holder[Id]

fn main() {
	mut h := IdHolder{
		value: 1
	}
	println(h.ref_name())
	println(h.set(5))
	println(h.value)
	println(h.put(6, true))
	println(h.put[bool](7, true))
	println(h.ref_names('a'))
	println(h.ref_names[string]('a'))
	mut p := &IdHolder{
		value: 2
	}
	println(p.ref_name())
	println(p.set(8))
	println(p.put(9, true))
	println('${h.value} ${p.value}')
}
