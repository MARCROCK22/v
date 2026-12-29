type Id = int
type Ids = []Id
type Cb = fn (int) string
type MM = map[string]int
struct Holder[T] { mut: value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${u}' }
fn (h Holder[T]) pair[U, W](u U, w W) string { return '${T.name},${U.name},${W.name}:${u}:${w}' }
fn (mut h Holder[T]) push[U](u U, v T) string { h.value = v return h.names(u) }
fn (h &Holder[T]) pn[U](u U) string { return h.names(u) + h.pair(u, h.value) }
fn (h Holder[T]) loop[U](us []U) string { mut s := '' for u in us { s += h.names(u) + ';' } for i, u in us { s += h.pair(i, u) + ';' } return s }
fn (h Holder[T]) opt[U](u ?U) string { if v := u { return h.names(v) } return 'none' }
fn (h Holder[T]) go_[U](u U) string { t := spawn h.names(u) return t.wait() }
fn body[T](x T) string { mut h := Holder[T]{x} mut s := h.push(Id(1), x) s += h.pn(Id(2)) s += h.loop([Id(3), Id(4)]) s += h.opt[Id](Id(5)) + h.go_(Id(6)) return s }
fn main() { println(body('q')) println(body(1.5)) println(body(Id(9)))
 h := Holder[Ids]{Ids([Id(1)])} println(h.names(Ids([Id(2)]))) println(h.names(h.value)) println(h.names(MM({'a': 1}))) println(h.pair(Id(1), MM({'a': 1})))
 f := Cb(fn (i int) string { return 'cb${i}' }) k := Holder[string]{'q'} println(k.names([Id(1)])) println(k.names({'a': Id(1)})) println(k.names(?Id(3))) _ = f }
