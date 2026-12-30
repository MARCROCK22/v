import geo
import shop

const limit = 20

fn main() {
	worker := geo.Worker{}
	println(geo.capacity(worker.jobs))
	println(limit)
	println(shop.capacity(shop.Desk{}.jobs))
}
