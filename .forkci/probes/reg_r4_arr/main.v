type Name = string
struct List[T] { mut: items []T }
fn (l List[T]) find[K](k K, eq fn (T, K) bool) int { for i, x in l.items { if eq(x, k) { return i } } return -1 }
fn (l List[T]) add[U](u U) []U { return [u] }
fn main() { mut l := List[Name]{ items: [Name('a'), Name('b')] } println(l.find(l.items[1], fn (a Name, b Name) bool { return a == b })) l.items = l.add(l.items[0]) println(l.items) }
