struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](t T, u U) string {
	return '${h.value}|${t}|${u}'
}

fn (h Holder[T]) with[U](u U) Holder[U] {
	return Holder[U]{u}
}

fn (h &Holder[T]) by_ref[U](u U) string {
	return '${h.value}&${u}'
}

fn (mut h Holder[T]) set[U](value T, u U) string {
	h.value = value
	return '${h.value}=${u}'
}

type Names = Holder[string]

struct Keep {
	f fn (int) string = unsafe { nil }
}

fn use(f fn (int) string) string {
	return f(4)
}

fn main() {
	n := Names{'q'}
	println(use(n.names[int]))
	k := Keep{
		f: n.names[int]
	}
	println(k.f(1))
	list := [n.names[int], n.by_ref[int]]
	println(list[1](2))
	g := fn [n] () string {
		f := n.names[bool]
		return f(true)
	}
	println(g())
}
