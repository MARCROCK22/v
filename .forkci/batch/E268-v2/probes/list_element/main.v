import geo
import shop

fn main() {
	worker := geo.Worker{}
	lists := worker.lists
	lists <- [geo.Job{ id: 5 }]
	list := <-lists
	println(list[0].id)
	println(lists.cap)
	println(shop.capacity(shop.Desk{}.jobs))
}
