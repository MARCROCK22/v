struct Host {
	offset int
}

fn helper(n int) string {
	return 'helper ${n}'
}

fn deeper[T](x T) string {
	return helper(int(sizeof(T))) + ' ${x}'
}

fn (h Host) used_once[T](x T) string {
	return deeper(x)
}

fn run[A](a A) {
	h := Host{}
	f := h.used_once[A]
	println(f(a).starts_with('helper'))
}

fn main() {
	run(1.5)
	run('s')
}
