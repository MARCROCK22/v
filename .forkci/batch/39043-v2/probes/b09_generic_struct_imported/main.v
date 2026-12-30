import config

fn main() {
	mut l := &config.box
	l.value = 3
	println(config.box.value)
}
