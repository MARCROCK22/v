import config

fn main() {
	own := config.Limits{}
	unsafe { config.grow(&own) }
	println(own.size)
}
