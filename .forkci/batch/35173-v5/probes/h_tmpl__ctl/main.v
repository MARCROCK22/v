fn show[T](value T) string {
	return 'show ${value}'
}
fn page() string {
	x := 4
	return $tmpl('t.txt')
}
fn main() {
	_ := show(u8(9))
	print(page().trim_space())
}
