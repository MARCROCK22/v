@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	v := Perm.read
	println(v.tag[int](5))
	println(v.tag('x'))
}
