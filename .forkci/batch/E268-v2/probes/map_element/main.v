import geo
import shop

fn main() {
	worker := geo.Worker{}
	maps := worker.maps
	maps <- {
		'a': geo.Job{ id: 5 }
	}
	entry := <-maps
	println(entry['a'].id)
	println(maps.cap)
	println(shop.capacity(shop.Desk{}.jobs))
}
