@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn use(f fn (int) string) {
	println(f(5))
}

fn main() {
	v := Perm.read
	use(v.tag[int])
}
