type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Holder[T]) deep[U](u U) string { k := Holder[U]{u} return h.names(u) + '/' + k.names(h.value) }
fn plain[T, U](h Holder[T], u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn top[A](a A) string { h := Holder[A]{a} return h.names(Id(4)) + ' ' + h.names(4) }
fn main() { println(top(1)) println(top(Id(2))) }
