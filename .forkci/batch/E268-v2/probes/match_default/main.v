import geo
import shop

fn main() {
	worker := geo.Worker{}
	println(geo.capacity(worker.jobs))
	println(worker.size)
	println(shop.capacity(shop.Desk{}.jobs))
}
