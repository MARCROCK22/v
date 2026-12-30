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
		println('${field.name} ${x.$(field.name)}')
	}
}

fn main() {
	show(Row{[Id(1)], {
		'k': Id(2)
	}, [Id(3), Id(4)]!, Id(5)})
}
