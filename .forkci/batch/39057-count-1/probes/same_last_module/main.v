import lib.zone
import app.zone as other

type Both = zone.Item | other.Item

fn show(b Both) string {
	return match b {
		zone.Item { 'lib ${b.a}' }
		other.Item { 'app ${b.b}' }
	}
}

fn main() {
	println(show(zone.Item{}))
	println(show(other.Item{}))
}
