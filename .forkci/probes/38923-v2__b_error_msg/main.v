fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct MyErr {
	Error
}

fn (e MyErr) msg() string {
	return show('err')
}

fn fail() ! {
	return MyErr{}
}

fn main() {
	fail() or { println(err) }
}
