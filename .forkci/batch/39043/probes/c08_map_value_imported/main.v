import config

fn main() {
	mut refs := map[string]&config.Limits{}
	refs['a'] = &config.limits
	println(refs.len)
}
