type Id = int
struct Holder[T] { value T }
struct Pl { v int }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Holder[T]) two[U](a U, b U) U { return b }
fn (h Pl) id[U](u U) U { return u }
fn id[U](u U) U { return u }
fn main() { h := Holder[Id]{3} println(h.id(h.value)) println(h.id(h.id(h.value))) }
