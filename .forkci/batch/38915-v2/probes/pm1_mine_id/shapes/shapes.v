module shapes
pub type Id = string
pub struct Item { pub: a int }
pub struct Holder[T] { pub: value T }
pub fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
pub fn (h Holder[T]) same[U](u U) U { return u }
pub fn (h Holder[T]) own[U](u U) string { k := Holder[U]{u} return h.names(Id('m')) + '/' + h.names(u) + '/' + k.names(Id('n')) + '/' + k.names(h.value) + '/' + h.names(h.same(u)) }
pub fn outer[T](x T) string { h := Holder[T]{x} g := Holder[Id]{Id('g')} return h.names(Id('i')) + ' ' + g.names(x) + ' ' + h.own(x) + ' ' + g.own(x) + ' ' + h.own(Id('z')) }
