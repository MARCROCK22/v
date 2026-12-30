fn copied[B](x B) B {
	return x
}
fn part[T](s T) string {
	return copied(s)[0..2].to_upper()
}
fn main() {
	println(part('hello'))
}
