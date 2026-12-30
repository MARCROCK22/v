import arrays
type Id = int
type Meters = f64
struct Holder[T] { value T arr []T }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) all() []T { return h.arr }
fn main() {
	h := Holder[Id]{value: 3, arr: [Id(4), Id(2)]}
	m := Holder[Meters]{value: 3.5, arr: [Meters(4.5), Meters(2)]}
	println(arrays.sum(h.arr)!)
	println(arrays.sum(h.all())!)
	println(arrays.max(h.all())!)
	println(arrays.min(m.all())!)
	println(arrays.sum(m.arr)!)
	println(arrays.fold(h.all(), Id(0), fn (a Id, b Id) Id { return a + b }))
	println(arrays.fold(h.arr, h.get(), fn (a Id, b Id) Id { return a + b }))
	println(arrays.distinct(h.all()).len)
	println(arrays.concat(h.all(), h.get()))
	println(arrays.concat(h.arr, h.value, h.get()))
}
