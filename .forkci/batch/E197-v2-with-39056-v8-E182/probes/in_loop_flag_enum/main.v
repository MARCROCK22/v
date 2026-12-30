@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	mut fs := []fn (int) string{}
	for v in [Perm.read, Perm.write] {
		fs << v.tag[int]
	}
	for f in fs {
		println(f(5))
	}
}
