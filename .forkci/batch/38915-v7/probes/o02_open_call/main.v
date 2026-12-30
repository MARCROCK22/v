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

fn (h Holder[T]) both[U, W](_ U, _ W) string {
	return '${T.name},${U.name},${W.name}'
}

fn (h Holder[T]) pair() (T, string) {
	return h.value, 'p'
}

fn two[U, W](_ U, _ W) string {
	return '${U.name},${W.name}'
}

fn item[U](_ []U) string {
	return U.name
}

fn held[U](_ Holder[U]) string {
	return U.name
}

fn take[U](mut n []int, u U) U {
	n << 1
	return u
}

type IdHolder = Holder[Id]
type IdHolder2 = IdHolder
type ScoreHolder = Holder[Score]

type Call = fn (int) int

fn inc(x int) int {
	return x + 1
}

fn mk[U](value U) Holder[U] {
	return Holder[U]{value}
}

fn many[U](us ...U) string {
	return '${U.name} ${us.len}'
}

fn g_for[T](h Holder[T]) string {
	mut out := []string{}
	for x in h.all() {
		out << h.names(x)
	}
	return out.join('')
}

fn g_formap[T](h Holder[T]) string {
	mut out := []string{}
	for _, x in h.dict() {
		out << name(x)
	}
	return out.join('')
}

fn g_arrvar[T](h Holder[T]) string {
	w := [h.value]
	return name(w)
}

fn g_clonevar[T](h Holder[T]) string {
	w := h.all().clone()
	return name(w[0])
}

fn main() {
	h := Holder[Call]{Call(inc)}
	println('for ' + g_for(h))
	println('formap ' + g_formap(h))
	println('arrvar ' + g_arrvar(h))
	println('clonevar ' + g_clonevar(h))
}
