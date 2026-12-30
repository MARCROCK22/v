struct Box[T] { b T }
type IntBox = Box[int]
struct Holder[T] { value T }
fn (h &Holder[T]) ref() &T { return &h.value }
fn (h Holder[T]) all() []T { return [h.value] }
fn held[U](x &Box[U]) string { return U.name }
fn helds[U](x []Box[U]) string { return U.name }
fn main() {
	h := Holder[IntBox]{Box[int]{1}}
	println(held(h.ref()))
	println(helds(h.all()))
}
