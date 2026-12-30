struct Settings {
	width int
	name  string
}

fn three(name string) (int, string, []int) {
	return name.len, name, [name.len]
}

fn main() {
	for name in ['width', 'name'] {
		count, text, mut list := three(name)
		list << count + 1
		println('${text.len} ${list}')
	}
}
