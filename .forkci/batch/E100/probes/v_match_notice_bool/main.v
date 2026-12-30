module main

const size = true

fn main() {
	$match size {
		true {
			println('found')
		}
		$else {
			println('else')
		}
	}
}
