struct Config {
	maybe ?int
}

fn run(config Config) {
	if config.maybe != none && config.maybe > 3 {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run(Config{
	maybe: 5
})
}
