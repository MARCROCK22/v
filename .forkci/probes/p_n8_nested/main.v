type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${u}' }
fn (h Holder[T]) hold[U](u Holder[U]) string { return '${T.name},${U.name}:${u.value}' }
fn (h Holder[T]) app[U, W](u U, f fn (U) W) W { return f(u) }
fn (h Holder[T]) many[U](us ...U) string { return '${T.name},${U.name}:${us}' }
fn (h Holder[T]) opt[U](u ?U) string { return '${T.name},${U.name}' }
fn (h Holder[T]) arr[U](u []U) string { return '${T.name},${U.name}:${u}' }
fn (h Holder[T]) mp[K, V](u map[K]V) string { return '${T.name},${K.name},${V.name}:${u}' }
fn (h Holder[T]) ptr[U](u &U) string { return '${T.name},${U.name}:${*u}' }
fn (h Holder[T]) mu[U](mut u U) string { return '${T.name},${U.name}:${u}' }
fn main() { h := Holder[string]{'q'} i := Holder[Id]{1}
 println(h.names(h.id(Id(1)))) println(h.names(h.id(i.id(Id(1))))) println(h.names(i.names(Id(2)))) println(i.names(h.names(Id(2))))
 println(h.hold(i)) println(i.hold(h)) println(h.hold(Holder[Id]{5}))
 println(h.app(Id(3), fn (x Id) string { return 'f${x}' })) println(h.app('a', fn (x string) Id { return Id(x.len) }))
 println(h.many[Id](Id(1), Id(2))) println(h.arr([Id(1)])) println(h.mp({Id(1): 'a'})) println(h.mp({'a': Id(1)}))
 mut x := Id(8) println(h.ptr(&x)) println(h.mu(mut x)) println(h.arr([][]Id{len: 1, init: [Id(2)]})) }
