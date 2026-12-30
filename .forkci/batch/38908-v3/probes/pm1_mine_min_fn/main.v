module main
import shapes
type Id = int
fn two[T, U](h shapes.Holder[T], u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn mine[T](x T) string { h := shapes.Holder[T]{x} return two(h, shapes.Id('s')) }
fn main() { println(mine(Id(1))) }
