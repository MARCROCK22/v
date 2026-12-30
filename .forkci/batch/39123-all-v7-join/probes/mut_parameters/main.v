struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

struct User {
	Host
	name string
}

fn plain[A](mut h Host, a A) string {
	f := h.tagged[A]
	return f(a)
}

fn promoted[A](mut u User, a A) string {
	f := u.tagged[A]
	return f(a)
}

fn argument[A](mut m Holder[A], a A) string {
	return call(m.names[A], a)
}

fn call[A](f fn (A) string, a A) string {
	return f(a)
}

fn local[A](a A) string {
	mut m := &Holder[A]{a}
	f := m.names[A]
	return f(a)
}

fn (mut m Holder[T]) own[U](u U) string {
	f := m.names[U]
	return f(u)
}

fn main() {
	mut h := Host{3}
	println(plain(mut h, 1.5))
	println(plain(mut h, 's'))
	mut u := User{
		Host: Host{4}
	}
	println(promoted(mut u, 1.5))
	println(promoted(mut u, 's'))
	mut m := Holder[bool]{true}
	println(argument(mut m, false))
	println(local('s'))
	println(m.own('s'))
	println(m.own(2))
}
