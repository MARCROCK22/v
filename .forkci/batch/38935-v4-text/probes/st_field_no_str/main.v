import other

struct Item {
	s string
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
	println('${Any(true)} ${Color.green}')
	println(flat('${Item{'x'}}'))
}
