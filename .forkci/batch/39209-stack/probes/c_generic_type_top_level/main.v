struct Box[T] {
	value T
}

$if Box[int] is string {
	fn init() {
		println('init')
	}
}

$if Box[int] in [string] {
	fn also() string {
		return 'wrong'
	}
} $else {
	fn also() string {
		return 'right'
	}
}

fn main() {
	println(also())
}
