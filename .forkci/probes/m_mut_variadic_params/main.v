type Id = int
struct Holder[T] { mut: value T }
@[params]
struct P[T] { v T }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}' }
fn (h Holder[T]) bump[U](mut u U) string { u += 1 return '${T.name},${U.name}:${u}' }
fn (mut h Holder[T]) set[U](v T, u U) string { h.value = v return '${T.name},${U.name}:${h.value}' }
fn (h &Holder[T]) ptr[U](u &U) string { return '${T.name},${U.name}' }
fn bump[U](mut u U) string { u += 1 return '${U.name}:${u}' }
fn many[U](us ...U) string { return '${U.name}:${us.len}' }
fn par[U](p P[U]) string { return U.name }
fn main() {
	mut h := Holder[Id]{1} mut g := Holder[string]{'q'} mut x := Id(1)
	println(h.bump(mut x)) println(g.bump(mut x)) println(bump(mut x)) println(x)
	println(bump(mut h.value)) println(g.bump(mut h.value)) println(h.value)
	println(h.set(h.value, x)) println(h.set(5, h.get())) println(g.set('z', h.get()))
	println(g.ptr(&x)) println(h.ptr(&x)) println(g.ptr(&h.value))
	println(many(h.value, h.value)) println(many(h.get(), h.get())) println(many(h.get(), 1)) println(many(...[h.get()]))
	println(par(v: h.get())) println(par(v: h.value)) println(par(P[Id]{h.get()}))
}
