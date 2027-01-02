const saved = twice(7)
const names = twice('a')

fn twice[T](x T) [2]T {
	return [x, x]!
}

fn main() {
	println(saved)
	println('${names}')
	println(names[1])
}
