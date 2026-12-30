type Num = int

const size = 5

$if Num is string && size == 5 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
