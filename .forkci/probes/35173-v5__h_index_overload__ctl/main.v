fn show[T](value T) string {
	return 'show ${value}'
}
struct A {}
fn (a A) [] (i int) string { return show(i) }
fn main() {
	_ := show(u8(9))
	a := A{}
	println(a[4])
}
