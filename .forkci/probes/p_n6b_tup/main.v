struct Holder[T] { value T }
fn (h Holder[T]) tup[U](u U) (T, U) { return h.value, u }
fn main() { h := Holder[int]{4} println(h.tup(1.5)) }
