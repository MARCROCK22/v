type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}:${h.value}:${u}' }
fn (h Holder[T]) none_[U]() string { return '${T.name},${U.name}:${h.value}' }
fn top[A](a A) string { h := Holder[string]{'q'} k := Holder[A]{a} return h.names[string, Id](Id(1)) + ' ' + h.names[Id](Id(1)) + ' ' + k.names[Id](Id(2)) + ' ' + k.none_[Id]() + ' ' + h.none_[A]() }
fn main() { h := Holder[string]{'q'} println(h.names[string, Id](Id(1))) println(h.none_[Id]()) println(h.none_[string, Id]()) println(top(1.5)) println(top(true)) }
