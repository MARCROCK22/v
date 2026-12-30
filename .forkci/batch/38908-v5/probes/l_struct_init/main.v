type Id = int
type Ids = []int
struct Holder[T] { value T }
struct Wide[A, B] { a A b B }
type Tree[T] = Leaf[T] | Nil
struct Leaf[T] { v T }
struct Nil {}
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}' }
fn (t Tree[T]) kind[U](u U) string { return '${T.name},${U.name}' }
fn (t Tree[T]) fold[U](init U, f fn (U, T) U) U { return match t { Leaf[T] { f(init, t.v) } Nil { init } } }
fn held[T](h Holder[T]) string { return T.name }
fn wide[A, B](w Wide[A, B]) string { return '${A.name},${B.name}' }
fn id[U](u U) U { return u }
fn main() {
	h := Holder[Id]{1}
	a := Holder{ value: h.get() } println(held(a)) println(a.names(h.get()))
	b := Holder{ value: h.value } println(held(b)) println(b.names('x'))
	c := Holder{ value: id(Id(1)) } println(held(c)) println(typeof(c).name)
	println(held(Holder{ value: h.get() })) println(held(Holder{ value: h.value })) println(held(Holder{ value: id(h.get()) }))
	println(wide(Wide{ a: h.get() b: 's' })) println(wide(Wide{ a: h.value b: id(h.get()) }))
	i := Holder[Ids]{[1]} j := Holder{ value: i.get() } println(held(j)) println(j.value.len)
	t := Tree[Id](Leaf[Id]{h.get()})
	println(t.kind('x')) println(t.kind(h.get())) println(t.kind(Id(1)))
	println(t.fold(Id(1), fn (a Id, b Id) Id { return a + b })) println(t.fold('', fn (a string, b Id) string { return a + '${b}' }))
}
