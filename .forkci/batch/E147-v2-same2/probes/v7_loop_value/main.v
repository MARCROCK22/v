module main

const low = -5
const ratio = -1.5
const size = 5
const on = true

struct Box {
	a int
	b &int = unsafe { nil }
}

fn main() {
	$for field in Box.fields {
		$if field.indirections - 5 == low {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
