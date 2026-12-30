const level = u8(5)

$match level {
	4 {
		fn init() {
			println('init')
		}
	}
	$else {}
}

fn main() {
	println('main')
}
