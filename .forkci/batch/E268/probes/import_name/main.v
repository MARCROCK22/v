import geo as g
import shop

fn main() {
	worker := g.Worker{}
	println(g.capacity(worker.jobs))
	println(shop.capacity(shop.Desk{}.jobs))
}
