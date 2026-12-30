import config

fn main() {
	refs := [&config.limits]
	println(refs[0].size)
}
