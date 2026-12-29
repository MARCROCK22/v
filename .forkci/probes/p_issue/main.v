type Id = int
struct Pair[T] { first T }
fn (p Pair[T]) names[U](_ U) string { return '${T.name}, ${U.name}' }
fn main() { p := Pair[string]{'a'}
 println(p.names(1))
 println(p.names(Id(1)))
 println(p.names[Id](Id(1))) }
