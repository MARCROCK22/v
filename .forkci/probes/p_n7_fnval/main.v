type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn main() { h := Holder[string]{'q'}
 f := h.names[Id]
 println(f(Id(1))) println(h.names(Id(2)))
 g := h.names[int]
 println(g(3)) }
