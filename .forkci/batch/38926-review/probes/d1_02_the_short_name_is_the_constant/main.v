import app.config
import config as globals

fn main() {
	globals.counter = 3
	config.counter = 3
	println(globals.counter + config.counter)
}
