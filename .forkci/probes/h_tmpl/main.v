fn show[T](value T) string {
	return 'show ${value}'
}
fn page() string {
	x := 4
	return $tmpl('t.txt')
}
fn main() {
	print(page().trim_space())
}
