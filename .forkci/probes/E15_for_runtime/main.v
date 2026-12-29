import os

fn main() {
	names := os.args
	$for name in names {
		println(name)
	}
	println('end')
}
