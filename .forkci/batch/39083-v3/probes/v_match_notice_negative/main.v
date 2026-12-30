module main

const size = -7

fn main() {
	$match size {
		-7 {
			println('found')
		}
		$else {
			println('else')
		}
	}
}
