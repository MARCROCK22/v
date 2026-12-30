import time
type Id = int
fn (i Id) str() string { return 'Id<${int(i)}>' }
struct Holder[T] { value T arr []T }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) show[U](u U) string { return '${u}' }
fn show[U](u U) string { return '${u}' }
fn show2[U](u U) string { return u.str() }
fn showall[U](us []U) string { return '${us}' }
fn main() {
	h := Holder[Id]{value: 3, arr: [Id(3), Id(4)]}
	println(show(h.value)) println(show(h.get())) println(show(h.arr[0])) println(show2(h.value)) println(show2(h.get()))
	println(h.show(h.value)) println(h.show(h.get()))
	for x in h.arr { println(show(x)) println(h.show(x)) }
	println(showall(h.arr)) println(showall([h.value])) println(showall([h.get()]))
	d := Holder[time.Duration]{value: 1500 * time.millisecond}
	println(show(d.value)) println(show(d.get())) println(d.show(d.get())) println(show(d.value * 2)) println(show(2 * time.second)) println(show(time.second * 2))
	x := d.value * 2
	println(show(x))
}
