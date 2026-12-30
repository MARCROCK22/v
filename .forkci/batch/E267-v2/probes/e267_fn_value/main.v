fn hello() string {
	return 'hello'
}

struct Item {
	run fn () string = hello
}

fn main() {
	items := map[string]Item{}
	println(items['a'].run())
}
