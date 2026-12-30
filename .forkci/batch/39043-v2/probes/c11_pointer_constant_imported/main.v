import config

fn main() {
	mut l := unsafe { config.state }
	l.size = 3
	println(config.state.size)
}
