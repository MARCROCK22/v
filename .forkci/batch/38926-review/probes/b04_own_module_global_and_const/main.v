import config
import user

fn main() {
	config.bump()
	println(config.counter)
	println(user.read())
}
