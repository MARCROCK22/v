import other
import os

fn main() {
	_ = other.touch()
	os.read_file('/no/such/file') or {
		println('no file')
		''
	}
	println(error('text').msg())
	println(error_with_code('text', 7).code())
}
