fn show[T](value T) string {
	return "show ${value}"
}

@[foo; bar]
struct S {}
fn main() { $for a in S.attributes { println(a.name) } }
