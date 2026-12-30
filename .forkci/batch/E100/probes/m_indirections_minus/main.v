struct Fields {
	plain  int
	nested &int = unsafe { nil }
}

fn main() {
	two := 2
	f := Fields{1, &two}
	mut n := 0
	$for field in Fields.fields {
		$if 1 - field.indirections == 0 {
			n += *f.$(field.name)
		} $else {
			n += f.$(field.name)
		}
	}
	println(n)
}
