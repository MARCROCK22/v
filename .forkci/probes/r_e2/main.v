module main
import shapes
import shapes as sh
type Id = int
struct Item { b int }
struct Local[T] { value T }
fn (l Local[T]) names[U](u U) string { return 'L${T.name},${U.name}:${l.value}:${u}' }
fn main() { h := shapes.Holder[Id]{1} println(h.names(shapes.Id('q'))) println(h.names(Id(2))) println(h.names(1.5)) k := shapes.Holder[shapes.Id]{shapes.Id('z')} println(k.names(Id(3))) println(k.names(shapes.Id('w'))) }
