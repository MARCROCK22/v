enum Color {
	red
	green
}

fn main() {
	$for value in Color.values {
		$if value.name[0..1] == 'r' {
			println('${value.name} equal')
		}
		$if value.name[0..1] in ['g'] {
			println('${value.name} in')
		}
	}
}
