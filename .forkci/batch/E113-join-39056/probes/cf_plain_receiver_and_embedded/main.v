struct P {
	a int
	b string
}

struct Host {
	n int
}

fn (h Host) tagged[T](x T) string {
	return '${h.n}:${x}'
}

struct User {
	Host
	name string
}

fn main() {
	h := Host{3}
	u := User{
		Host: Host{4}
		name: 'u'
	}
	$for field in P.fields {
		f := h.tagged[string]
		println(f(field.name))
		g := u.tagged[int]
		println(g(1))
	}
}
