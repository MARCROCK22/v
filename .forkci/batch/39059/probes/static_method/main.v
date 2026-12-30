struct Maker {}

fn Maker.all[T](list ...T) string {
	return '${T.name} ${list}'
}

fn main() {
	println(Maker.all(1, 2))
}
