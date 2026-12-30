interface Speaker {
	speak() string
}

struct User {
	name string
}

fn (u User) speak() string {
	return 'i am ' + u.name
}

fn (v Speaker) tag[T](x T) string {
	return '${v.speak()}:${x}'
}

fn main() {
	mut fs := []fn (int) string{}
	for v in [Speaker(User{'u'}), Speaker(User{'w'})] {
		fs << v.tag[int]
	}
	for f in fs {
		println(f(5))
	}
}
