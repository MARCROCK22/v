import json2

struct Config {
	port int = 8
}

const x = json2.decode[Config]('{"port": 9}') or { Config{} }

fn main() {
	println(x.port)
}
