@[generated]
module main

struct thing {
	n int
}

fn show[T](x T) {
	$match T {
		thing {
			println('it')
		}
		int {
			println('int')
		}
		$else {
			println('other')
		}
	}
}

fn main() {
	show(thing{1})
	show(1)
	show('a')
}
