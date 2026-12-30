type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Row {
	ids  []Id
	by   map[string]Id
	pair [2]Id
	id   Id
}

fn show[T](x T) {
	$for field in T.fields {
		value := x.$(field.name)
		println('${field.name} ${value}')
		println(value)
	}
}

fn main() {
	show(Row{[Id(1)], {
		'k': Id(2)
	}, [Id(3), Id(4)]!, Id(5)})
}
