module shapes

pub struct Host {
pub:
	offset int
}

pub fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

pub struct User {
	Host
}

pub fn (u User) tagged(x int) string {
	return 'own ${x}'
}

pub fn run[U, A](u U, a A) string {
	f := u.tagged[A]
	return f(a)
}

pub fn own[A](a A) string {
	u := User{
		Host: Host{3}
	}
	f := u.tagged[A]
	return f(a)
}
