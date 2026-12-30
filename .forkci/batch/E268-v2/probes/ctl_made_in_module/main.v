import geo
import shop

fn main() {
	println(geo.capacity(geo.new_worker().jobs))
	println(shop.capacity(shop.Desk{}.jobs))
}
