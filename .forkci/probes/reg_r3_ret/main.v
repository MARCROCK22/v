type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) with[U](u U) Holder[U] { return Holder[U]{u} }
fn main() { mut h := Holder[Id]{3} h = h.with(h.value) println(h.value) }
