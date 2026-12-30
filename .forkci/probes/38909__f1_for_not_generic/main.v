struct Pt {
	a int
	b string
}

fn main() {
	$for field in Pt.fields {
		g := fn (s string) []string {
			return [s, s]
		}
		println(g(field.name))
	}
}
