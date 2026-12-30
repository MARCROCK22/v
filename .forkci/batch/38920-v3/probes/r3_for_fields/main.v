module main

struct S {
	a int
}

fn main() {
	$for field in S.fields {
		println(field.name)
		println({
			'a'
		})
	}
}
