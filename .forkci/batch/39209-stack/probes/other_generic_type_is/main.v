struct Box[T] {
	value T
}

fn main() {
	$if Box[int] is Box[int] {
		println('same')
	} $else {
		println('other')
	}
}
