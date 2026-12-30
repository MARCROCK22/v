import lib.app.zone
import lib.zone as low

fn test_next() {
	assert zone.next() == low.number() + 1
}
