struct Box[T] {
	value T
}

fn main() {
	$if Box[int] in [Box[int], string] {
		println('same')
	} $else {
		println('other')
	}
}
