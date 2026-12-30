import config
import app.config as app_config

fn main() {
	n := &app_config.active
	println(*n)
	println(config.active)
}
