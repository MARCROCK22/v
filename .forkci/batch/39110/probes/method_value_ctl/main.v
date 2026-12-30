struct Own {
	name int = 5
}

fn (o Own) get() int {
	return o.name
}

fn main() {
	f := Own{}.get
	println(f())
}
