fn show[T](value T) string {
	return "show ${value}"
}

struct V { n int }
fn (a V) str() string { return show(a.n) }
fn main() {
	assert V{1} == V{1}
	println('ok')
}
