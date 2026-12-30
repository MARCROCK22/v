enum Color {
	red
	green
}

fn main() {
	$for item in Color.values {
		$if item.name == 'red' {
			println('red ${item.name}')
		} $else {
			println('other ${item.name}')
		}
	}
}
