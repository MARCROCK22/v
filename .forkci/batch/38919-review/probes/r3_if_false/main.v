module main

fn main() {
	$if windows {
		println({
			'a'
		})
	}
	println(1)
}
