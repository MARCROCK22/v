@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn run(v Perm) {
	f := v.tag[int]
	println(f(5))
}

fn main() {
	run(Perm.read)
}
