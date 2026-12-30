import maps.zone as z
import draw.shapes as zone

fn main() {
	first := z.Shared{"a", 1}
	second := zone.Shared{2}
	println("${z.limit} ${zone.limit} ${first.id} ${second.total}")
}
