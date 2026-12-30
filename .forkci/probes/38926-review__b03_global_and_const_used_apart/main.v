import config
import user

fn main() {
	config.counter++
	println(config.counter)
	println(user.read())
}
