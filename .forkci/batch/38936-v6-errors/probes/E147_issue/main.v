const level = u8(5)

$if level == 4 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
