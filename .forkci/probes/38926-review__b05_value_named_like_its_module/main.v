import config

fn main() {
	mut c := config.Config{}
	c.set()
	println(c)
	config.change(mut c)
	println(c.size)
	println(c.sides)
	mut h := config.Holder[string]{}
	h.put('x')
	println(h.size)
	mut list := [config.Config{}, config.Config{}]
	println(config.all(mut list))
	println(config.local())
}
