fn show[T](value T) string {
	return 'show ${value}'
}
struct Amount {
	n int
}
fn (a Amount) str() string { return show(a.n) }
struct T {
	a Amount
}
fn main() {
	_ := show(u8(9))
	t := T{Amount{4}}
	println(fn [t] () string {
		mut r := ''
		$for f in T.fields { r += '${t.$(f.name)}' }
		return r
	}())
}
