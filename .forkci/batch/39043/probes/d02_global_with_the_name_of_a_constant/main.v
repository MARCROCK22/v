import config
import app.config as app_config

fn main() {
	mut n := &config.active
	unsafe {
		*n = 4
	}
	println(config.active)
	println(app_config.active)
}
