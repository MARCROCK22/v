module main
import shapes
import shapes as sh
type Id = int
struct Item { b int }
struct Local[T] { value T }
fn (l Local[T]) names[U](u U) string { return 'L${T.name},${U.name}:${l.value}:${u}' }
fn mine[T](x T) string { h := shapes.Holder[T]{x} l := Local[shapes.Id]{shapes.Id('p')} return h.names(Id(1)) + ' ' + h.names(shapes.Id('s')) + ' ' + l.names(x) + ' ' + l.names(Id(2)) + ' ' + Local[Id]{3}.names(shapes.Id('t')) + ' ' + h.own(Id(4)) + ' ' + h.own(x) }
fn main() {
 println(shapes.outer(Id(1))) println(shapes.outer(shapes.Id('a'))) println(shapes.outer('s')) println(shapes.outer(2))
 println(mine(Id(1))) println(mine(sh.Id('a'))) println(mine('s')) println(mine(2))
 h := shapes.Holder[Item]{Item{1}} println(h.names(Id(1))) println(h.names(shapes.Item{2})) println(h.names(shapes.Id('q'))) }
