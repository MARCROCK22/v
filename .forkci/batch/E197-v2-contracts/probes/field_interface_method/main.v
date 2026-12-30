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

struct Holder {
	cb fn (int) string @[required]
}

fn main() {
	v := Speaker(User{'u'})
	h := Holder{
		cb: v.tag[int]
	}
	println(h.cb(5))
}
