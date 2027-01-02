import other

struct Item {
	s string
}

fn (i Item) str() string {
	return 'main item ${i.s}'
}

type Any = f64 | bool

fn (a Any) str() string {
	return 'main any'
}

enum Color {
	green
}

fn (c Color) str() string {
	return 'main color'
}

fn flat(s string) string {
	return s.replace('\n', ' ')
}

fn main() {
	println(flat('${other.holder().item}'))
	println(flat('${other.holder()}'))
	println('${Item{'x'}} ${Any(true)} ${Color.green}')
}
