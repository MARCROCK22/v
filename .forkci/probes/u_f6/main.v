type Id = int
struct Holder[T] { value T }
struct Pl { v int }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Holder[T]) two[U](a U, b U) U { return b }
fn (h Pl) id[U](u U) U { return u }
fn id[U](u U) U { return u }
fn main() { h := Holder[string]{'q'} a := h.id(Id(1)) println(h.id(a)) b := h.id(h.id(Id(1))) println(b) }
