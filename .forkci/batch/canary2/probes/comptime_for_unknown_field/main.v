struct Settings {
	n int
}

fn main() {
	s := Settings{}
	$for field in s.missing.fields {
		println(field.name)
	}
	println('end ${s.n}')
}
