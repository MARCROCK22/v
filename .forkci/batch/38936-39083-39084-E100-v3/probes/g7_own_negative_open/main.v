module main

const low = -5
const ratio = -1.5
const size = 5
const on = true

$if low % 0 == 1 {
	fn init() {
		println('init')
	}
}

$if size == 5 && low >>> 1 == 0 {
	const shifted = 1
} $else $if low / 0 == 1 {
	const shifted = 2
}

$if on && low << 40 == 0 {
	fn cleanup() {
		println('cleanup')
	}
} $else {
	fn cleanup() {
		println('other cleanup')
	}
}

fn main() {
	println('main')
}
