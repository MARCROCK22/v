module main

const level = u8(5)

$if threads {
	const inner = u8(1)

	$if inner == 2 {
		fn init() {
			println('init')
		}
	}
}

$if level == 5 {
	fn name() string {
		return 'five'
	}
}

fn main() {
	println(name())
}
