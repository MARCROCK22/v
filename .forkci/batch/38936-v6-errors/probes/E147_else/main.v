const level = u8(5)

$if level == 5 {
	fn name() string {
		return 'then'
	}
} $else {
	fn name() string {
		return 'else'
	}
}

fn main() {
	println(name())
}
