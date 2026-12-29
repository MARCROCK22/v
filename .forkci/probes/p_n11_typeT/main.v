type Id = int
struct T { z int }
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${u}' }
fn main() { h := Holder[string]{'q'} println(h.names(Id(3))) k := Holder[T]{T{1}} println(k.names(Id(3))) println(k.names(T{2})) println(h.names(T{2})) }
