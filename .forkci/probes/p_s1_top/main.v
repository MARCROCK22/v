type Id = int
struct Holder[T] { value T }
fn Holder.conv[T, U](h Holder[T], u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn main() { h := Holder[string]{'q'}
 println(Holder.conv(h, Id(1)))
 println(Holder.conv(h, 1.5))
 println(Holder.conv(Holder[Id]{3}, 'x'))
 println(Holder.conv(Holder[Id]{3}, Id(4))) }
