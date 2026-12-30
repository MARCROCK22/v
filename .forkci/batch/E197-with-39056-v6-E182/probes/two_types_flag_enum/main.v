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
	f := v.tag[int]
	g := v.tag[string]
	println(f(5))
	println(g('x'))
}
