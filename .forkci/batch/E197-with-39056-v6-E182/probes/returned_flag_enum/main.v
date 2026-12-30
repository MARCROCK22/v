@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn make() fn (int) string {
	v := Perm.read
	return v.tag[int]
}

fn main() {
	f := make()
	println(f(5))
}
