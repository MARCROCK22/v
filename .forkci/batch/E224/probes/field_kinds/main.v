enum Color {
	red
	green
}

type Value = int | string

struct Point {
	x int
}

struct Item {
	color Color
	value Value
	point Point
	text  []string
	names map[string]int
}

fn show[T]() {
	$for field in T.fields {
		list := $zero([]field.typ)
		value := $zero(?field.typ)
		println('${typeof(list).name} ${list.len} ${value == none}')
	}
}

fn main() {
	show[Item]()
}
