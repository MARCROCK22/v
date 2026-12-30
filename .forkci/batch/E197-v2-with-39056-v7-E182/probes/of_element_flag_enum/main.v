@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	vs := [Perm.write, Perm.read]
	f := vs[1].tag[int]
	println(f(5))
}
