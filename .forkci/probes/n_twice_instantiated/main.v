type Id = int
struct Holder[T] { value T arr []T }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}' }
fn (h Holder[T]) self() string { return h.names(h.get()) + ' ' + h.names(h.value) + ' ' + h.names(h.arr[0]) + ' ' + h.names(h.id(h.get())) + ' ' + one(h.get()) + ' ' + one(h.id(h.value)) }
fn one[U](u U) string { return U.name }
fn main() {
	h := Holder[Id]{value: 1, arr: [Id(1)]}
	g := Holder[int]{value: 1, arr: [1]}
	s := Holder[string]{value: 'q', arr: ['q']}
	println(h.self()) println(g.self()) println(s.self())
	println(one(h.get()) + one(g.get()) + one(s.get())) println(h.names(g.get()) + g.names(h.get()) + s.names(h.get()) + s.names(g.get()))
}
