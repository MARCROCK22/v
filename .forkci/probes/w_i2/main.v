type Id = int
struct Holder[T] { value T }
struct Pl { v int }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${u}' }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Pl) id[U](u U) U { return u }
fn id[U](u U) U { return u }
fn top[A](a A) A { h := Holder[A]{a} return h.id(h.id(h.id(a))) }
fn main() { println(top(Id(1))) println(top('s')) }
