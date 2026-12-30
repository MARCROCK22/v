struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn find(name string) ?(int, string) {
	if name == 'name' {
		return none
	}
	return name.len, name.to_upper()
}

enum Color {
	red
	green
}

type Shape = Settings | int

@[first]
@[second]
struct Marked {
	x int
}

fn (m Marked) add(left int, right int) int {
	return m.x + left + right
}

fn main() {
	$for item in Marked.attributes {
		mut count, text := pair(item.name)
		count += 1
		println('${count} ${text.len}')
		if length, name := find(item.name) {
			println('${length + 1} ${name.len}')
		}
	}
	println(Marked{}.add(1, 2))
}
