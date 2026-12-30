import shapes

struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

struct User {
	Host
	name string
}

fn main() {
	u := User{
		Host: Host{8}
	}
	println(shapes.run(u, 5))
	println(shapes.run(u, 's'))
}
