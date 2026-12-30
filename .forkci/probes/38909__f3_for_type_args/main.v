struct Pt {
	a int
	b string
}

fn fields[T](x T) {
	$for field in T.fields {
		f := fn [T](x T) []T {
			return [x, x]
		}
		println('${field.name} ${f[T](x).len}')
	}
}

fn main() {
	fields(Pt{})
}
