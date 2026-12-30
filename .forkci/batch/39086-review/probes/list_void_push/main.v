fn run[T](x T) {
	f := fn [T](x T) {
		println(x)
	}
	mut ts := []thread{}
	ts << spawn f(x)
	ts << spawn f(x)
	ts.wait()
}

fn main() {
	run(1)
	run('s')
}
