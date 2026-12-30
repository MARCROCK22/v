import config
import app.config as app_config

fn main() {
	config.counter = 3
	config.table << 6
	println(config.counter)
	println(config.table)
	println(app_config.counter)
	println(app_config.table)
}
