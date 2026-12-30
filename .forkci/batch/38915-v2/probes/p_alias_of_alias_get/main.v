type Raw = int
type Id = Raw
struct Holder[T] { value T arr []T }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}' }
fn main() {
	h := Holder[Id]{value: 3, arr: [Id(4)]}
	println(h.names(h.get()))
}
