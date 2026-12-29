type Id = int
fn (i Id) tag() string { return 'id-${int(i)}' }
struct Store[T] { items []T first T }
fn (s Store[T]) show[U](u U) string { return u.tag() }
fn (s Store[T]) names[U](u U) string { return '${T.name},${U.name}' }
fn all[T](s Store[T]) { for x in s.items { println(s.names(x)) } }
fn main() { s := Store[Id]{ items: [Id(1)], first: 2 } all(s) }
