struct Vec[T] {
	x T
}

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn words[T](x T) []Vec[string] {
	return [vec('a'), vec('b')]
}

fn flags[T](x T) []Vec[bool] {
	return [vec(true), vec(!true)]
}

fn plain[T](x T) []Vec[int] {
	return [vec(1), vec(2)]
}

fn runes[T](x T) []Vec[rune] {
	return [vec(`a`)]
}

fn main() {
	println(words(1).map(it.x))
	println(flags(1).map(it.x))
	println(plain('a').map(it.x))
	println(runes(1)[0].x)
}
