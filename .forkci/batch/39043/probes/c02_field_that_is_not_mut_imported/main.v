import config

struct View {
	l &config.Limits
}

fn main() {
	mut v := View{
		l: &config.limits
	}
	println(v.l.size)
}
