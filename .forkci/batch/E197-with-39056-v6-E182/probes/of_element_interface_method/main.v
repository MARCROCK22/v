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
	vs := [Speaker(User{'w'}), Speaker(User{'u'})]
	f := vs[1].tag[int]
	println(f(5))
}
