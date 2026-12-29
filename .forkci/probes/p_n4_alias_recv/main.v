type Id = int
struct Holder[T] { value T }
type HS = Holder[string]
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn main() { h := HS(Holder[string]{'q'})
 println(h.names(1))
 println(h.names(Id(1))) }
