import os

fn main() {
	$for name in os.args[0].split('/') {
		println(name)
	}
	println('end')
}
