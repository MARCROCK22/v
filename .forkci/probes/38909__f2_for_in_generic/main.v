struct Pt {
	a int
	b string
}

fn fields[T](x T) {
	$for field in T.fields {
		g := fn (s string) []string {
			return [s, s]
		}
		println(g(field.name))
	}
}

fn main() {
	fields(Pt{})
}
