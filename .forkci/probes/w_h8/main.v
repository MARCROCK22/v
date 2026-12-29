type Id = int
struct Holder[T] { value T }
struct Pl { v int }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${u}' }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Pl) id[U](u U) U { return u }
fn id[U](u U) U { return u }
fn main() { println(id(id(id(Id(1))))) p := Pl{1} println(p.id(p.id(p.id(Id(1))))) }
