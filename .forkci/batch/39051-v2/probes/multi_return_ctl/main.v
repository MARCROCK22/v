fn work() (int, []string) {
	return 1, ['a']
}

fn start() thread (int, []string) {
	return spawn work()
}

fn main() {
	t := start()
	a, b := t.wait()
	println(a)
	println(b)
}
