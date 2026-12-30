fn same[T](value T) T {
	return value
}
type Name = string
fn (n Name) str() string {
	return same('name')
}
fn main() {
	panic(Name('x'))
}
