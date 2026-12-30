import config
import app.config as app_config

fn add(mut list []int) {
	list << 1
}

fn main() {
	app_config.counter = 3
	app_config.table << 1
	app_config.limits.size++
	add(mut app_config.table)
	config.counter = 3
	println(config.counter + app_config.counter)
}
