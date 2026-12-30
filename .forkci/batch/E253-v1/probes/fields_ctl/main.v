@[generated]
module main

struct Thing {
	n int
}

struct Row {
	a Thing
	b int
	c []Thing
	d ?Thing
}

fn show[T](x T) {
	$for field in T.fields {
		$if field.typ is $struct {
			println('${field.name} struct')
		} $else {
			println('${field.name} other')
		}
		$if field.typ is Thing {
			println('${field.name} is it')
		} $else {
			println('${field.name} is not it')
		}
	}
}

fn main() {
	show(Row{})
}
