@[generated]
module main

struct Thing {
	n int
}

struct Row {
	maybe ?Thing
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
		'a': Thing{1}
	})
	show(Thing{1})
	show(1)
}
