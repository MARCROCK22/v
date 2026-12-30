module main

const size = 5

fn main() {
	$if size !in [3, 4] && size in [5] && size &4 == 4 {
		println('a')
	}
}
