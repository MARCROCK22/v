@[generated]
module main

struct thing {
	n int
}

struct Row {
	a thing
	b int
	c []thing
	d ?thing
}

fn show[T](x T) {
	$for field in T.fields {
		$if field.typ is $struct {
			println('${field.name} struct')
		} $else {
			println('${field.name} other')
		}
		$if field.typ is thing {
			println('${field.name} is it')
		} $else {
			println('${field.name} is not it')
		}
	}
}

fn main() {
	show(Row{})
}
