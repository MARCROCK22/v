type Id = int
type Any = Id | string
struct Holder[T] { value T arr []T m map[string]T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}' }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Holder[T]) opt() ?T { return h.value }
fn (h Holder[T]) same[U](a U, b U) bool { return a == b }
fn one[U](u U) string { return U.name }
fn id[U](u U) U { return u }
fn main() {
	h := Holder[Id]{value: 3, arr: [Id(4)], m: {'a': Id(5)}}
	for x in h.arr { println(one(x) + h.names(x)) }
	for i, x in h.arr { println(one(x) + h.names(i)) }
	for k, v in h.m { println(one(k) + one(v) + h.names(v) + h.names(k)) }
	if v := h.opt() { println(one(v) + h.names(v)) }
	s := Any(Id(1))
	if s is Id { println(one(s) + h.names(s)) }
	match s { Id { println(one(s) + h.names(s)) } string { println(one(s)) } }
	println(h.arr.map(one(it))) println(h.arr.map(h.names(it))) println(h.arr.map(id(it)).map(one(it))) println(h.arr.map(h.id(it)).map(h.names(it)))
	println(h.arr.filter(h.same(it, h.value))) println(h.arr.any(h.same(it, 4)))
	mut z := []Id{} z << id(h.value) z << h.id(h.value) println(one(z) + '${z.len}')
	println(one(h.value + 1) + one(1 + h.value) + one(-h.value) + one(h.value + h.arr[0]) + one(h.value == 1))
	println(h.names(h.value + 1) + h.names(-h.value) + h.names(h.value + h.arr[0]))
}
