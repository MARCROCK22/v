import json2

struct Config {
	port int = 8
}

fn main() {
	x := json2.decode[Config]('{') or { Config{} }
	println(x.port)
}
