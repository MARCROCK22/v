fn show[T](value T) string {
	return 'show ${value}'
}
struct MyErr {
	Error
}
fn (e MyErr) msg() string { return show(4) }
fn f() ! { return MyErr{} }
fn main() {
	_ := show(u8(9))
	f() or { println(err) }
}
