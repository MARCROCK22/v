type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) own[T](x T) string { return '${T.name}:${x}' }
fn (h Holder[T]) both[T, U](x U) string { return '${T.name},${U.name}:${x}' }
fn (h Holder[T]) both2[U, T](x U) string { return '${T.name},${U.name}:${x}' }
fn main() { h := Holder[Id]{1}
 println(h.own(Id(2)))
 println(h.both(Id(2)))
 println(h.both('x'))
 println(h.both2('x'))
 g := Holder[string]{'q'}
 println(g.both(Id(3)))
 println(g.both2(Id(3)))
 println(g.both[string, Id](Id(3))) }
