struct Holder[T] { value T }
type Id = int
fn (h Holder[T]) many[U](us ...U) string { return '${T.name},${U.name}:${us}' }
fn many[U](us ...U) string { return '${U.name}:${us}' }
fn main() { h := Holder[string]{'q'} println(many(Id(1), Id(2))) println(h.many(1, 2)) println(h.many(Id(1), Id(2))) }
