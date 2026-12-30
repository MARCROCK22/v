import config

fn main() {
	mut l := &config.active
	l.size = 3
	mut n := &config.counter
	unsafe {
		*n = 4
	}
	mut refs := []&config.Limits{}
	refs << &config.active
	refs[0].size++
	println(config.active.size)
	println(config.counter)
}
