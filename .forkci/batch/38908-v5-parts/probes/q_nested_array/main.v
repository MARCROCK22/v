type Ids = []int
struct Holder[T] { value T arr []T }
fn (h Holder[T]) all() []T { return h.arr }
fn elem[U](x [][]U) string { return U.name }
fn main() {
	h := Holder[Ids]{value: [1], arr: [Ids([1])]}
	println(elem(h.all()))
}
