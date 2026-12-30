import config
import app.config as app_config

fn add(mut list []int) {
	list << 1
}

fn grow(mut l config.Limits) {
	l.size++
}

fn main() {
	config.limits.grow()
	grow(mut config.limits)
	println(config.limits.size)
	add(mut config.table)
	config.table.sort()
	println(config.table)
	config.table.clear()
	println(config.table)
	println(app_config.table)
	println(app_config.limits.size)
}
