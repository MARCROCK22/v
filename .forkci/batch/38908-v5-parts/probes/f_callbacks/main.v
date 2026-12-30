type Id = int
type Handler = fn (int) int
struct Holder[T] { value T arr []T }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) app[U](f fn (U) string, u U) string { return '${U.name}=' + f(u) }
fn (h Holder[T]) app2[U](u U, f fn (U) string) string { return '${U.name}=' + f(u) }
fn (h Holder[T]) app3[U](f fn (T) U) U { return f(h.value) }
fn app[U](f fn (U) string, u U) string { return '${U.name}=' + f(u) }
fn app2[U](u U, f fn (U) string) string { return '${U.name}=' + f(u) }
fn call[F](f F, x int) int { return f(x) }
fn call2[U](f fn (U) U, x U) U { return f(x) }
fn show_id(i Id) string { return 'id${i}' }
fn show_int(i int) string { return 'int${i}' }
fn inc(x int) int { return x + 1 }
fn main() {
	h := Holder[Id]{value: 3, arr: [Id(4)]}
	println(app(show_id, h.value)) println(app(show_id, h.get())) println(app2(h.value, show_id)) println(app2(h.get(), show_id))
	println(app(show_int, h.value)) println(app2(h.value, show_int)) println(app2(h.get(), show_int))
	println(h.app(show_id, h.value)) println(h.app2(h.get(), show_id)) println(h.app2(h.arr[0], show_id))
	println(h.app(show_int, h.value)) println(h.app2(h.value, show_int))
	println(h.app3(show_id)) println(h.app3(fn (i Id) Id { return i + 1 }))
	println(app2(h.value, fn (i Id) string { return 'c${i}' }))
	println(h.arr.map(app2(it, show_id))) println(h.arr.map(h.app2(it, show_id)))
	k := Holder[Handler]{value: inc, arr: [Handler(inc)]}
	println(call(k.value, 1)) println(call(k.get(), 1)) println(call(k.arr[0], 1))
	println(call2(k.value, 1)) println(call2(k.get(), 1)) println(call2(k.arr[0], 1))
}
