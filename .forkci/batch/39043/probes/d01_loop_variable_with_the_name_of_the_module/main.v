import config

struct Box {
mut:
	limits config.Limits
}

fn main() {
	mut boxes := [Box{}]
	for mut config in boxes {
		mut l := &config.limits
		l.size = 3
	}
	println(boxes[0].limits.size)
}
