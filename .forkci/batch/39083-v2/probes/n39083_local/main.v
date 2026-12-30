fn main() {
	local := 0x10
	$if local == 16 {
		println('then')
	} $else {
		println('else')
	}
}
