import x.json2 as json

struct P {
	name string
}

fn main() {
	p := json.decode[P]('{"name":"n"}')!
	println("${p.name} ${json.encode(p)}")
}
