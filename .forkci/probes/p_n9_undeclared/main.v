type Id = int
struct U { z int }
struct Holder[T] { value T }
fn (h Holder[T]) foo(x U) string { return '${T.name}:${x.z}' }
fn (h Holder[T]) bar[W](x U, w W) string { return '${T.name}:${x.z},${W.name}' }
fn main() { h := Holder[Id]{1}
 println(h.foo(U{3})) println(h.bar(U{3}, 's')) println(h.bar(U{3}, Id(4)))
 g := Holder[string]{'q'} println(g.foo(U{3})) println(g.bar(U{3}, Id(4))) }
