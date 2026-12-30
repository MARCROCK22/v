type Id = int

fn (r Id) tagged[T](x T) string {
	return 'id ${x} ${T.name}'
}

fn main() {
	u := Id(3)
	f := u.tagged[int]
	println(f(5))
}
