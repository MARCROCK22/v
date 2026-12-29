type Id = int
struct Holder[T] { value T }
fn Holder.conv[T, U](h Holder[T], u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn show[W](w W) string { return '<${W.name}:${w}>' }
fn outer[T](x T) string {
 h := Holder[string]{'q'}
 a := Holder.conv(h, Id(1))
 b := Holder.conv(Holder[T]{x}, Id(2))
 c := Holder.conv(Holder[Id]{3}, x)
 return a + ' ' + b + ' ' + c + ' ' + show(Holder.conv(h, Id(7))) + show(Holder.conv(Holder[T]{x}, Id(7))) + show(Holder.conv(Holder[Id]{8}, x))
}
fn main() { println(outer(1.5))
 println(outer('s'))
 println(outer(Id(9))) }
