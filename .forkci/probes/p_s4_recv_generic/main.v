type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) conv[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Holder[T]) second[U](u U) U { return u }
fn (h Holder[T]) first[U](u U) T { return h.value }
fn show[W](w W) string { return '<${W.name}:${w}>' }
fn wrap[W](w W) []W { return [w] }
fn outer[T](x T) string {
 h := Holder[string]{'q'}
 a := h.conv(Id(1))
 b := Holder[T]{x}.conv(Id(2))
 c := Holder[Id]{3}.conv(x)
 d := wrap(h.second(Id(1)))
 e := wrap(h.first(Id(1)))
 f := wrap(Holder[Id]{4}.first(x))
 g := wrap(Holder[Id]{4}.second(x))
 return a + ' ' + b + ' ' + c + ' ' + show(h.conv(Id(7))) + show(Holder[T]{x}.conv(Id(7))) + show(Holder[Id]{8}.conv(x)) + '${typeof(d).name}${d} ${typeof(e).name}${e} ${typeof(f).name}${f} ${typeof(g).name}${g}'
}
fn main() { println(outer(1.5))
 println(outer('s'))
 println(outer(Id(5))) }
