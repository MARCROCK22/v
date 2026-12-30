struct Config {
	maybe ?int
}

const config = Config{
	maybe: 5
}

fn run() {
	if config.maybe != none && config.maybe > 3 {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run()
}
