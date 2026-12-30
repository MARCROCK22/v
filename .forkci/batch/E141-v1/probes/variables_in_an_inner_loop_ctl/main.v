struct Settings {
	width int
	name  string
}

struct Point {
	x int
	y int
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	for name in ['width', 'name'] {
		count, text := pair(name)
		$for inner in Point.fields {
			println('${inner.name} ${count + 1} ${text.len}')
		}
	}
}
