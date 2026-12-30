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

struct Outer {
	v Speaker
}

fn main() {
	o := Outer{
		v: Speaker(User{'u'})
	}
	f := o.v.tag[int]
	println(f(5))
}
