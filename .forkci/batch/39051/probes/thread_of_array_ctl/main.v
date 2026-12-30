fn work() string {
	return 'a'
}

fn start() thread string {
	return spawn work()
}

fn main() {
	t := start()
	println(t.wait())
}
