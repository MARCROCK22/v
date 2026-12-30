import boxes

struct Local {
	size int
	name string
	words []string
}

fn read[T](mine T) string {
	return '${boxes.Box{}.n}' + T.name
}

fn main() {
	println(read(Local{ size: 99 }))
	println(read('s'))
}
