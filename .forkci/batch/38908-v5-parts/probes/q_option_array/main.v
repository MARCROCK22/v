type Ids = []int
struct Holder[T] { value T }
fn (h Holder[T]) opt() ?T { return h.value }
fn elem[U](x ?[]U) string { return U.name }
fn main() {
	h := Holder[Ids]{[1]}
	println(elem(h.opt()))
}
