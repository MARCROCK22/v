type Id = int
struct Holder[T] { value T }
struct Pl { value int }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Pl) names[U](u U) string { return 'Pl,${U.name}:${h.value}:${u}' }
fn plain[T, U](h Holder[T], u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn one[U](u U) string { return '${U.name}:${u}' }
fn top[A](a A) string { h := Holder[A]{a} return plain(h, Id(4)) + ' ' + plain(h, 4) }
fn main() { println(top(1)) println(top(Id(2))) println(top('s')) }
