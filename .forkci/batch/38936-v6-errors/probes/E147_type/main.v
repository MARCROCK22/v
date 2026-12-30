type Num = int

$if Num is string {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
