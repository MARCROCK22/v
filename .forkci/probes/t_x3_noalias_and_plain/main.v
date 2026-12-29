type Id = int
type Name = string
struct Holder[T] { value T }
struct Plain { n int }
struct Node[T] { value T next &Node[T] = unsafe { nil } }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) map_[U](f fn (T) U) Holder[U] { return Holder[U]{f(h.value)} }
fn (h Holder[T]) fold[A](init_ A, f fn (A, T) A) A { return f(init_, h.value) }
fn (p Plain) id[U](u U) U { return u }
fn (n &Node[T]) len_() int { return if n.next == unsafe { nil } { 1 } else { 1 + n.next.len_() } }
fn (n &Node[T]) find[K](k K, eq fn (T, K) bool) ?T { if eq(n.value, k) { return n.value } if n.next == unsafe { nil } { return none } return n.next.find(k, eq) }
fn main() { h := Holder[Id]{3} println(h.get()) println(typeof(h.get()).name)
 println(h.map_(fn (i Id) string { return 'n${i}' }).get()) println(typeof(h.map_(fn (i Id) Name { return Name('n${i}') })).name)
 println(h.fold(Name('a'), fn (a Name, i Id) Name { return Name('${a}${i}') })) println(Holder[string]{'xy'}.fold(Id(1), fn (a Id, s string) Id { return Id(int(a) + s.len) }))
 println(Plain{1}.id(Id(4))) println(typeof(Plain{1}.id(Id(4))).name)
 b := &Node[Id]{value: 2} a := &Node[Id]{value: 1, next: b} println(a.len_()) println(a.find('2', fn (i Id, s string) bool { return i.str() == s }) or { Id(-1) })
 c := &Node[string]{value: 'k'} println(c.find(Id(1), fn (s string, i Id) bool { return s.len == int(i) }) or { 'none' }) }
