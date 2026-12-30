import geo
import shop

fn main() {
	worker := geo.Worker[int]{}
	println(geo.capacity(worker.jobs))
	println(shop.capacity(shop.Desk{}.jobs))
}
