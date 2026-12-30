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

fn show[T](value T) {
	$for field in T.fields {
		count, text := pair(field.name)
		$for inner in Point.fields {
			println('${inner.name} ${count + 1} ${text.len}')
		}
	}
	println(value)
}

fn main() {
	show(Settings{}.width)
	show(Settings{})
}
