interface Get {
	get() int
}

struct Five {}

fn (f Five) get() int {
	return 5
}

struct Own {
	name Get = Five{}
}

fn main() {
	println(Own{}.name.get() + 1)
}
