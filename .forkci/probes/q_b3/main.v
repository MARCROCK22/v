type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Holder[T]) deep[U](u U) string { k := Holder[U]{u} return h.names(u) + '/' + k.names(h.value) }
fn plain[T, U](h Holder[T], u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn top[A, B](a A, b B) string { h := Holder[A]{a} g := Holder[B]{b} return h.names(b) + ' ' + g.names(a) }
fn main() { println(top('a', Id(2))) println(top(Id(1), 'b')) println(top(Id(1), Id(1))) }
