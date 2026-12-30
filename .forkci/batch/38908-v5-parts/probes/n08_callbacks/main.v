type Id = int
type Number = int
type Score = Number
type Numbers = []int
type Ids = []Id
type Table = map[string]Id

struct Box[T] {
	item T
}

type IntBox = Box[int]
type IdBox = Box[Id]
type IdBox2 = IdBox

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn (h Holder[T]) opt() ?T {
	return h.value
}

fn (h Holder[T]) res() !T {
	return h.value
}

fn (h &Holder[T]) ref() &T {
	return &h.value
}

fn (h Holder[T]) dict() map[string]T {
	mut m := map[string]T{}
	m['a'] = h.value
	return m
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn name[U](_ U) string {
	return U.name
}

type Change = fn (Id) Id

fn inc(x Id) Id {
	return x + 1
}

fn apply[U](f fn (U) U, u U) string {
	return '${U.name} ${f(u)}'
}

fn apply_all[U](fs []fn (U) U) string {
	return '${U.name} ${fs.len}'
}

fn main() {
	h := Holder[Change]{inc}
	println(apply(h.get(), Id(1)))
	println(apply_all(h.all()))
	println(apply(inc, Id(2)))
}
