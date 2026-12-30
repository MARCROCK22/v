import config

fn main() {
	mut refs := []&config.Limits{}
	refs << &config.limits
	refs[0].size = 3
	println(config.limits.size)
}
