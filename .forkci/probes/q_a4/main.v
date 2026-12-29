type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Holder[T]) deep[U](u U) string { k := Holder[U]{u} return h.names(u) + '/' + k.names(h.value) }
fn plain[T, U](h Holder[T], u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn main() { h := Holder[int]{1} g := Holder[Id]{2} println(h.names(Id(3))) println(g.names(3)) println(h.names(3)) println(g.names(Id(3))) }
