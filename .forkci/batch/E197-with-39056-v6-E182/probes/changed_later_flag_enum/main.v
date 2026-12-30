@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	mut v := Perm.read
	f := v.tag[int]
	v = Perm.write
	println(f(5))
	println(v.tag[int](5))
}
