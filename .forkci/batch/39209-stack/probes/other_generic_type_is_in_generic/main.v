struct Box[T] {
	value T
}

fn show[T]() {
	$if Box[T] is Box[int] {
		println('same')
	} $else {
		println('other')
	}
}

fn main() {
	show[int]()
	show[string]()
}
