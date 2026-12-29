type Id = int
type Name = string
struct Holder[T] { value T }
fn (h Holder[T]) conv[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Holder[T]) same[U](u U) U { return u }
fn (h Holder[T]) val[U](u U) T { _ = u return h.value }
fn (h Holder[T]) deep[U](u U) string { k := Holder[U]{u} return h.conv(u) + '/' + k.conv(h.value) + '/' + k.conv(Id(7)) + '/' + leaf(h.same(u)) + leaf(k.val(h.value)) + leaf(k.same(Id(6))) }
fn (h Holder[T]) deeper[U, W](u U, w W) string { return h.deep(u) + ' ' + h.deep(w) + ' ' + Holder[U]{u}.deep(w) + ' ' + Holder[W]{w}.deep(h.value) + ' ' + h.two(w, u) }
fn (h Holder[T]) two[U, W](u U, w W) string { return '${T.name},${U.name},${W.name}:${h.value}:${u}:${w}' }
fn leaf[X](x X) string { return '<${X.name}:${x}>' }
fn top[A, B](a A, b B) string { h := Holder[A]{a} g := Holder[B]{b}
 return h.deeper(b, a) + '\n' + g.deeper(Id(3), a) + '\n' + h.two(h.same(b), g.same(a)) + leaf(h.val(Id(1))) }
fn main() {
 println(top(Id(1), 'x')) println(top('x', Id(1))) println(top(Name('n'), Id(2))) println(top(1.5, Id(2))) println(top(Id(1), Id(2))) println(top(1, Id(2))) println(top(Id(2), 1)) }
