import geo
import shop

struct Boss {
	geo.Worker
}

fn main() {
	boss := Boss{}
	println(geo.capacity(boss.jobs))
	println(shop.capacity(shop.Desk{}.jobs))
}
