fn show[T](value T) string {
	return "show ${value}"
}

enum E { a b }
fn (e E) name() string { return show(int(e)) }
fn main() { $for v in E.values { println(v.value.name()) } }
