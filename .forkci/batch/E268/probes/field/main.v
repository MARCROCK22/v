import geo
import shop

struct Team {
	worker geo.Worker
}

fn main() {
	team := Team{}
	println(geo.capacity(team.worker.jobs))
	println(shop.capacity(shop.Desk{}.jobs))
}
