type Id = int
struct Holder[T] { value T arr []T }
struct Pl { v Id }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${u}' }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) opt() ?T { return h.value }
fn (h Pl) names[U](u U) string { return 'Pl,${U.name}:${u}' }
fn one[U](u U) string { return '${U.name}:${u}' }
fn two[T, U](h Holder[T], u U) string { return '${T.name},${U.name}:${u}' }
 fn main() { h := Holder[Id]{value: 3, arr: [Id(4)]} g := Holder[string]{value: 'q'} p := Pl{5} _ = h _ = g _ = p
println(g.names(h.get())) println(p.names(h.get())) println(one(h.get())) println(two(h, h.get())) x := h.get() println(one(x)) println(typeof(h.value).name) println(typeof(h.get()).name) }
