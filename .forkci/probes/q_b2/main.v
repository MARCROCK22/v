type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Holder[T]) deep[U](u U) string { k := Holder[U]{u} return h.names(u) + '/' + k.names(h.value) }
fn plain[T, U](h Holder[T], u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn top[A](a A) string { h := Holder[[]A]{[a]} return h.names(Id(1)) + h.names([Id(2)]) + h.names(a) }
fn main() { println(top('s')) println(top(Id(5))) }
