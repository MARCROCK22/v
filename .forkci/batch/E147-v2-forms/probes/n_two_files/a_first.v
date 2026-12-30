module main

const level = u8(5)

$if level == 4 {
	fn name() string {
		return 'four'
	}
} $else {
	fn name() string {
		return 'else'
	}
}
