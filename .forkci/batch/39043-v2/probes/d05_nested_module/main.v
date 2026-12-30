import app.config

fn main() {
	mut l := &config.limits
	l.size = 3
	println(config.limits.size)
}
