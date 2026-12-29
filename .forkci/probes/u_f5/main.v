type Id = int
struct Holder[T] { value T }
struct Pl { v int }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Holder[T]) two[U](a U, b U) U { return b }
fn (h Pl) id[U](u U) U { return u }
fn id[U](u U) U { return u }
fn main() { println(id(id(Id(1)))) p := Pl{1} println(p.id(p.id(Id(1)))) }
