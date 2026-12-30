import user
import maps.zone

struct Conf {
	size int = zone.limit * 2
	row  [zone.limit]u8
}

fn main() {
	c := Conf{}
	println("${c.size} ${c.row.len}")
	println(user.text())
	far := user.Conf{}
	println(far.size)
}
