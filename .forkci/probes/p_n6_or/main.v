type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) opt[U](u U, ok bool) ?U { if ok { return u } return none }
fn (h Holder[T]) res[U](u U, ok bool) !T { if ok { return h.value } return error('${T.name},${U.name}') }
fn (h Holder[T]) tup[U](u U) (T, U) { return h.value, u }
fn (h Holder[T]) arr[U](u U) []U { return [u, u] }
fn (h Holder[T]) mp[U](u U) map[string]U { return {'k': u} }
fn (h Holder[T]) mk[U](u U) Holder[U] { return Holder[U]{u} }
fn try_(h Holder[string]) !string { x := h.res(Id(1), true)! return x }
fn main() { h := Holder[string]{'q'}
 println(h.opt(Id(1), true) or { Id(5) }) println(h.opt(Id(1), false) or { Id(5) })
 println(h.res(Id(1), true) or { err.msg() }) println(h.res(Id(1), false) or { err.msg() })
 println(try_(h) or { 'e' })
 if v := h.opt(Id(3), true) { println('${typeof(v).name} ${v}') }
 a, b := h.tup(Id(6)) println('${typeof(a).name}${a} ${typeof(b).name}${b}')
 println(h.arr(Id(1))) println(typeof(h.arr(Id(1))).name) println(h.mp(Id(2)))
 k := h.mk(Id(3)) println('${typeof(k).name} ${k.value}')
 println(h.mk(Id(3)).mk('s').mk(Id(4)).arr(1.5)) }
