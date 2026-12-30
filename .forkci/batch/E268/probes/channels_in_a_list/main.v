import geo
import shop

fn main() {
	worker := geo.Worker{}
	for jobs in worker.list {
		println(geo.capacity(jobs))
	}
	println(shop.capacity(shop.Desk{}.jobs))
}
