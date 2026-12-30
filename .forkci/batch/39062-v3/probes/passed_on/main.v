import user
import zone

fn same[T](value T) T {
	return value
}

fn main() {
	pair := same(user.Pair{})
	near := same(zone.make())
	far := same(user.make())
	row := zone.Row{}
	println("${pair.a.len} ${pair.b.cells.len} ${near.len} ${far.len} ${row.cells.len} ${user.size(near)} ${user.size([zone.limit]u16{})}")
}
