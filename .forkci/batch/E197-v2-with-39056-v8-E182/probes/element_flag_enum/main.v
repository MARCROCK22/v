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
	fs := [v.tag[int]]
	println(fs[0](5))
}
