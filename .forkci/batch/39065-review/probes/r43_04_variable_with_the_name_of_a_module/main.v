import other

struct Limits {
mut:
	size int
}

struct Settings {
mut:
	limits Limits
}

fn main() {
	mut config := Settings{}
	mut l := &config.limits
	l.size = 3
	mut refs := []&Limits{}
	refs << &config.limits
	refs[0].size++
	println(config.limits.size)
	println(other.value())
}
