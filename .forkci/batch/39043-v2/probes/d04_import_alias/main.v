import config as cfg

fn main() {
	mut l := &cfg.limits
	l.size = 3
	println(cfg.limits.size)
}
