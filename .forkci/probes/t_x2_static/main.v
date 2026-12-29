type Id = int
struct Holder[T] { mut: value T }
fn Holder.of[T](v T) Holder[T] { return Holder[T]{v} }
fn Holder.with[T, U](v T, u U) string { return '${T.name},${U.name}:${v}:${u}' }
fn Holder.name[T](h Holder[T]) string { return '${T.name}:${h.value}' }
fn Holder.swap[U, T](h Holder[T], u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn top[A](a A) string { return Holder.with(a, Id(1)) + ' ' + Holder.swap(Holder.of(a), Id(2)) + ' ' + Holder.of(Id(3)).names(a) + ' ' + Holder.of(a).names(Id(4)) + ' ' + Holder.name(Holder.of(Id(5))) }
fn main() { println(Holder.with('s', Id(1))) println(Holder.with(Id(1), 's')) println(Holder.swap(Holder.of('s'), Id(2))) println(Holder.swap(Holder.of(Id(2)), 's')) println(Holder.of(Id(3)).names('z')) println(Holder.of('z').names(Id(3))) println(Holder.name(Holder.of(Id(5)))) println(top(1.5)) println(top('g')) }
