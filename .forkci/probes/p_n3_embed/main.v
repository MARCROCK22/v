type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (mut h Holder[T]) set[U](u U, v T) string { h.value = v return '${T.name},${U.name}:${h.value}' }
struct E1 {
 Holder[string]
 n int
}
struct E2 { E1 }
struct E3 { Holder[Id] }
fn main() { mut e := E1{ Holder: Holder[string]{'q'} }
 println(e.names(Id(1))) println(e.set(Id(1), 'zz'))
 e2 := E2{ E1: e } println(e2.names(Id(1)))
 mut e3 := E3{ Holder: Holder[Id]{4} } println(e3.names('x')) println(e3.names(Id(2))) println(e3.set('x', Id(8))) }
