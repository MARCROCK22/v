type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Ids = []Id

fn map_of_list[T](x T) map[string][]T {
	return {
		'k': [x]
	}
}

fn show_map[T](x T) string {
	mut out := ''
	for _, list in map_of_list(x) {
		out += '${list}'
	}
	return out
}

fn list_of[T](x T) []T {
	return [x]
}

fn show_rows[T](x T) string {
	mut out := ''
	for row in list_of([x]) {
		out += '${row}'
	}
	return out
}

fn main() {
	println(show_map(7))
	println(show_map(Id(7)))
	println(show_rows(7))
	println(show_rows(Id(7)))
	mut rows := [Ids([Id(1)])]
	for mut r in rows {
		println('${r}')
	}
}
