@[generated]
module main

struct Thing {
	n int
}

struct Row {
	a Thing
	b int
}

fn inner[T](x T) {
	$if T is $struct {
		println('struct')
	} $else {
		println('other')
	}
}

fn show[T](x T) {
	$for field in T.fields {
		value := x.$(field.name)
		inner(value)
		$if value is $struct {
			println('struct')
		} $else {
			println('other')
		}
	}
}

fn main() {
	show(Row{})
}
