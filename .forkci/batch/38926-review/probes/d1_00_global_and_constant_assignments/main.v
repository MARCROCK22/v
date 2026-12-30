import config
import app.config as app_config

fn main() {
	config.counter = 3
	config.counter += 2
	config.counter++
	println(config.counter)
	config.limits.size = 4
	config.limits.sides << 1
	config.limits.sides[0] = 8
	println(config.limits.size)
	println(config.limits.sides)
	config.table[0] = 6
	println(config.table)
	config.bump()
	println(config.counter)
	println(config.limits.size)
	println(config.table)
	println(app_config.counter)
	println(app_config.table)
	println(app_config.limits.size)
}
