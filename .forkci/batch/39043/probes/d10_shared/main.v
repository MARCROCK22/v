import config

struct App {
mut:
	limits shared config.Limits
}

fn main() {
	mut app := App{}
	lock app.limits {
		app.limits.size = 3
	}
	mut l := &app
	rlock l.limits {
		println(l.limits.size)
	}
}
