@[generated]
module main

struct thing {
	n int
}

struct Row {
	maybe ?thing
}

fn show[T](x T) {
	$if T is $option {
		println('option')
	} $else $if T is $map {
		println('map')
	} $else $if T is $struct {
		println('struct')
	} $else {
		println('other')
	}
}

fn main() {
	show(Row{}.maybe)
	show({
		'a': thing{1}
	})
	show(thing{1})
	show(1)
}
