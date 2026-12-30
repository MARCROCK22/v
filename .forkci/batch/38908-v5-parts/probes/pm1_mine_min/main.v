module main
import shapes
type Id = int
fn mine[T](x T) string { h := shapes.Holder[T]{x} return h.names(shapes.Id('s')) }
fn main() { println(mine(Id(1))) }
