type Id = int
interface Shelf[T] { get() T }
struct UI { v Id }
fn (u UI) get() Id { return u.v }
struct Holder[T] { value T }
fn (h Holder[T]) use[U](s Shelf[U]) string { return '${T.name},${U.name}:${s.get()}' }
fn (h Holder[T]) val[U, W](_ Shelf[U], w W) string { return '${T.name},${U.name},${W.name}:${w}' }
enum Co { red blue }
type CA = Co
fn (h Holder[T]) en[U](u U) string { return '${T.name},${U.name}:${u}' }
fn main() { h := Holder[string]{'q'} println(h.use(Shelf[Id](UI{3}))) println(h.val(Shelf[Id](UI{3}), Id(4)))
 println(h.en(CA.red)) println(h.en(CA(Co.blue)))
 }
