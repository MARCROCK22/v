import config { limits }

fn main() {
	mut l := &limits
	l.size = 3
	println(limits.size)
}
