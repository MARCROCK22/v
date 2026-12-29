type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) same[U](u U) bool { $if U is T { return true } $else { return false } }
fn (h Holder[T]) get() T { return h.value }
fn main() { h := Holder[Id]{3} println(h.same(h.value)) println(h.same(h.get())) }
