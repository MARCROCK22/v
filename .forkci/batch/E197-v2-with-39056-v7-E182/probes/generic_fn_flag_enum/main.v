@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn run[T](x T) {
	v := Perm.read
	f := v.tag[T]
	println(f(x))
}

fn main() {
	run(5)
	run('x')
}
