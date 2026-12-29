module main
import shapes
import shapes as sh
type Id = int
struct Item { b int }
struct Local[T] { value T }
fn (l Local[T]) names[U](u U) string { return 'L${T.name},${U.name}:${l.value}:${u}' }
fn main() { l := Local[shapes.Id]{shapes.Id('p')} println(l.names(Id(2))) println(l.names(shapes.Id('r'))) println(Local[Id]{3}.names(shapes.Id('t'))) println(Local[Id]{3}.names(Id(4))) }
