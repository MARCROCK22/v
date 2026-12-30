module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

$match level {
	4 {
		fn name() string {
			return 'four'
		}
	}
	5 {
		fn name() string {
			return 'five'
		}
	}
	$else {
		fn name() string {
			return 'else'
		}
	}
}

fn main() {
	println(name())
}
