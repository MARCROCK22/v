fn show[T](value T) string {
	return 'show ${value}'
}
struct A {}
fn (a A) [] (i int) string { return show(i) }
fn main() {
	a := A{}
	println(a[4])
}
