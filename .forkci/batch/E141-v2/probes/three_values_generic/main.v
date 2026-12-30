struct Settings {
	width int
	name  string
}

fn three(name string) (int, string, []int) {
	return name.len, name, [name.len]
}

fn show[T](value T) {
	$for field in T.fields {
		count, text, mut list := three(field.name)
		list << count + 1
		println('${text.len} ${list}')
	}
	println(value)
}

fn main() {
	show(Settings{}.width)
	show(Settings{})
}
