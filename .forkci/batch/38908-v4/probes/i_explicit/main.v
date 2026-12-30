type Id = int
struct Holder[T] { value T }
struct Two[A, B] { a A b B }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}' }
fn (h Holder[U]) swapped[T](t T) string { return '${U.name},${T.name}' }
fn (t Two[A, B]) three[C](c C) string { return '${A.name},${B.name},${C.name}' }
fn (t Two[A, B]) four[C, D](c C, d D) string { return '${A.name},${B.name},${C.name},${D.name}' }
fn one[U](u U) string { return U.name }
fn id[U](u U) U { return u }
fn main() {
	h := Holder[Id]{1} g := Holder[string]{'q'} t := Two[string, Id]{'a', 2}
	println(one[int](h.value)) println(one[int](h.get())) println(one[Id](h.get())) println(one(id[int](h.value))) println(one(id[Id](h.get())))
	println(h.names[int](h.value)) println(h.names[Id](h.value)) println(g.names[int](h.get())) println(g.names(id[int](h.get()))) println(g.names(id[Id](h.get())))
	println(g.swapped(Id(1))) println(h.swapped('x')) println(h.swapped(h.get()))
	println(t.three(t.b)) println(t.three(Id(1))) println(t.three(1.5)) println(t.four(t.a, t.b)) println(t.four(t.b, t.a)) println(t.four(1, Id(1)))
	println(t.three[int](t.b)) println(t.four[int, Id](t.b, t.b))
}
