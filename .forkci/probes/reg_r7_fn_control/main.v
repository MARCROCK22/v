type Id = int
fn (i Id) tag() string { return 'id-${int(i)}' }
struct Store[T] { items []T }
fn show[U](u U) string { return u.tag() }
fn main() { s := Store[Id]{ items: [Id(1), Id(2)] } for x in s.items { println(show(x)) } }
