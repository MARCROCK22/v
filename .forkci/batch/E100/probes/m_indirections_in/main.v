struct Fields {
	plain  int
	nested &int = unsafe { nil }
}

fn main() {
	two := 2
	f := Fields{1, &two}
	mut n := 0
	$for field in Fields.fields {
		$if field.indirections + 1 in [2] {
			n += *f.$(field.name)
		} $else {
			n += f.$(field.name)
		}
	}
	println(n)
}
