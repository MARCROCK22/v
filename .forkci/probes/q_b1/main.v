type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Holder[T]) deep[U](u U) string { k := Holder[U]{u} return h.names(u) + '/' + k.names(h.value) }
fn plain[T, U](h Holder[T], u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn top[A](a A) string { h := Holder[A]{a} g := Holder[Id]{4} return h.names(g.value) + g.names(a) + h.deep(Id(1)) + g.deep(a) }
fn main() { println(top('s')) println(top(1.5)) }
