type Id = int
struct S { a Id b string c f64 }
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Holder[T]) enc[U](u U) string { mut s := '' $for f in U.fields { s += h.names(u.$(f.name)) + ';' } return s + h.names(Id(1)) }
fn each[T](t T) string { h := Holder[string]{'q'} mut s := '' $for f in T.fields { s += h.names(t.$(f.name)) + ';' } return s + h.names(Id(2)) }
fn main() { println(Holder[string]{'q'}.enc(S{1, 'x', 2.5})) println(Holder[Id]{8}.enc(S{1, 'x', 2.5})) println(each(S{4, 'y', 1.5}))
 x := if true { Holder[string]{'q'}.names(Id(1)) } else { '' } println(x) m := match x { '' { 'e' } else { Holder[f64]{1.5}.names(Id(2)) } } println(m)
 arr := [Holder[string]{'a'}, Holder[string]{'b'}] for h in arr { println(h.names(Id(3))) } println(arr[0].names(Id(4))) println({'k': arr[1]}['k'].names(Id(5))) println((&arr[0]).names(Id(6))) }
