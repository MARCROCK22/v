type Num = int | string
type NumA = Num
struct Holder[T] { value T arr []T }
fn (h Holder[T]) get() T { return h.value }
fn show[U](u U) string {
	mut s := U.name
	$if U is $sumtype {
		$for v in U.variants {
			if u is v { s += ' ' + typeof(u).name }
		}
	}
	return s
}
fn m(u NumA) string { return match u { int { 'i' } string { 's' } } }
fn pass[U](u U, f fn (U) string) string { return U.name + f(u) }
fn main() {
	h := Holder[NumA]{value: NumA(Num(1)), arr: [NumA(Num('x'))]}
	println(show(h.value)) println(show(h.get())) println(show(h.arr[0]))
	println(pass(h.value, m)) println(pass(h.get(), m)) println(pass(h.arr[0], m))
	v := h.get()
	if v is int { println(show(v)) }
}
