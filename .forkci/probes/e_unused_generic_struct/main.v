struct Box[T] { v T }
fn (b Box[T]) get() T { return b.v }
fn (b Box[T]) broken() string { return b.v.nothing() }
struct S { a int }
fn main() { $for f in S.fields { println(f.name) } }
