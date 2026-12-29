module main
import shapes
import shapes as sh
type Id = int
struct Item { b int }
struct Local[T] { value T }
fn (l Local[T]) names[U](u U) string { return 'L${T.name},${U.name}:${l.value}:${u}' }
fn main() { h := shapes.Holder[Item]{Item{1}} println(h.names(Id(1))) println(h.names(shapes.Item{2})) println(h.names(shapes.Id('q'))) }
