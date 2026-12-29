type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (mut h Holder[T]) mset[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn run(f fn () string) string { return f() }
fn gen[T](x T) string { h := Holder[T]{x}
 f := fn [h, x] [T]() string { return h.names(Id(1)) + '|' + h.names(x) }
 g := fn [h] [T](y T) string { return h.names(y) + '|' + h.names(Id(3)) }
 return f[T]() + ' ' + g[T](x) }
fn main() { h := Holder[string]{'q'}
 println(run(fn [h] () string { return h.names(Id(1)) }))
 mut m := Holder[string]{'q'}
 println(run(fn [mut m] () string { return m.mset(Id(1)) + m.names(Id(2)) }))
 ids := [Id(1), Id(2)]
 println(ids.map(h.names(it)))
 println(ids.map(|x| h.names(x)))
 println(gen('s')) println(gen(1.5)) println(gen(Id(4))) }
