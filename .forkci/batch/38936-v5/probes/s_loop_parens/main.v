module main

const five = 5

struct S {
	a &int = unsafe { nil }
	b int
}

fn main() {
	$for field in S.fields {
		$if (field.indirections + 1) * 2 == 4 {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
