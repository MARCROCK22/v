type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) foo(x U) string { return '${T.name}:${U.name}' }
fn main() { h := Holder[string]{'q'} println(h.foo(Id(3))) }
