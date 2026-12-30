struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

struct Middle {
	Host
}

fn (r Middle) tagged(x int) string {
	return 'middle ${x}'
}

struct User {
	&Middle
}

fn run() {
	u := User{
		Middle: &Middle{}
	}
	f := u.tagged[int]
	println(f(5))
}

fn main() {
	run()
}
