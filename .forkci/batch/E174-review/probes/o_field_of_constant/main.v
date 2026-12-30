fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

struct Config {
	port ?int
}

const c = Config{
	port: 5
}

fn run() {
	if c.port != none {
		println(c.port + 1)
	}
}

fn main() {
	run()
}
