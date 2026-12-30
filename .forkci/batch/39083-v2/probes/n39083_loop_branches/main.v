struct Fields {
	plain  int
	nested &int = unsafe { nil }
}

fn total(f Fields) int {
	mut n := 0
	$for field in Fields.fields {
		$if field.indirections == 0x1 {
			n += *f.$(field.name)
		} $else {
			n += f.$(field.name)
		}
	}
	return n
}

fn main() {
	two := 2
	println(total(Fields{1, &two}))
}
