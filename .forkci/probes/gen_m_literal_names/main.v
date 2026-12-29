type Id = int
fn (i Id) tag() string { return 'id-${int(i)}' }
struct Store[T] { items []T first T }
fn (s Store[T]) show[U](u U) string { return u.tag() }
fn (s Store[T]) names[U](u U) string { return '${T.name},${U.name}' }
fn (s Store[T]) each(x T) { println(s.names(1.5)) println(s.names('a')) }
fn main() { s := Store[Id]{ items: [Id(1)], first: 2 } s.each(3) }
