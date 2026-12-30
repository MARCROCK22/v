enum Color {
	red
	green
}

fn main() {
	$for item in Color.values {
		$if item.name.len == 3 {
			println('red ${item.name}')
		} $else {
			println('other ${item.name}')
		}
	}
}
