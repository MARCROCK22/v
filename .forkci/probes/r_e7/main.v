module main
import shapes
import shapes as sh
type Id = int
struct Item { b int }
struct Local[T] { value T }
fn (l Local[T]) names[U](u U) string { return 'L${T.name},${U.name}:${l.value}:${u}' }
fn mine[T](x T) string { h := shapes.Holder[T]{x} return h.own(Id(4)) + ' ' + h.own(x) }
fn main() { println(mine(1.5)) println(mine(true)) }
