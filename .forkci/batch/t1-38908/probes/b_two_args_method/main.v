type Id = int
struct Holder[T] { value T arr []T }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) two[U](a U, b U) string { return '${T.name}:${U.name}' }
fn (h Holder[T]) dflt[U](u U, v T) string { return '${T.name}:${U.name}:${v}' }
fn main() {
	h := Holder[Id]{value: 3, arr: [Id(3), Id(4)]}
	n := 5
	println(h.two(h.value, n))
	println(h.two(n, h.value))
	println(h.two(h.value, 2))
	println(h.two(2, h.value))
	println(h.two(h.get(), n))
	println(h.two(n, h.get()))
	println(h.dflt(n, h.value))
	println(h.dflt(n, n))
	println(h.dflt(h.value, n))
}
