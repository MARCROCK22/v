import geo
import shop

fn other() int {
	return geo.capacity(geo.Worker{}.jobs)
}

fn main() {
	first := geo.Worker{}
	second := geo.Worker{}
	first.jobs <- geo.Job{ id: 1 }
	println(first.jobs.len)
	println(second.jobs.len)
	println(other())
	println(shop.capacity(shop.Desk{}.jobs))
}
