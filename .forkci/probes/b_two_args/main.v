type Id = int
struct Holder[T] { value T arr []T }
fn (h Holder[T]) get() T { return h.value }
fn two[U](a U, b U) string { return U.name }
fn max2[U](a U, b U) U { return if a > b { a } else { b } }
fn in_list[U](xs []U, x U) string { return '${U.name}:${x in xs}' }
fn main() {
	h := Holder[Id]{value: 3, arr: [Id(3), Id(4)]}
	n := 5
	println(two(h.value, n))
	println(two(n, h.value))
	println(two(h.value, 2))
	println(two(2, h.value))
	println(two(h.get(), n))
	println(two(n, h.get()))
	println(two(h.get(), 2))
	println(two(2, h.get()))
	println(two(h.arr[0], h.value))
	println(two(Id(1), n))
	println(two(n, Id(1)))
	println(two(Id(1), 2))
	println(two(2, Id(1)))
	println(max2(h.value, n))
	println(max2(n, h.get()))
	println(max2(h.value, 2))
	println(max2(Id(1), 2))
	println(typeof(max2(h.value, n)).name)
	println(typeof(max2(n, h.value)).name)
	println(in_list(h.arr, h.value))
	println(in_list(h.arr, 3))
	println(in_list(h.arr, n))
	println(in_list([1, 2, 3], h.value))
	println(in_list([1, 2, 3], h.get()))
}
