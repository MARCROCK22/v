type Id = int
struct Holder[T] { value T }
struct Pl { v int }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Holder[T]) two[U](a U, b U) U { return b }
fn (h Pl) id[U](u U) U { return u }
fn id[U](u U) U { return u }
fn top[A](a A) A { h := Holder[A]{a} return h.id(h.id(a)) }
fn main() { println(top(Id(1))) println(top('s')) }
