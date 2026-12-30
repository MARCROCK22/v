import db.sqlite
import maps.zone
import user

struct Row {
	id int @[primary]
}

fn main() {
	db := sqlite.connect(':memory:') or { panic(err) }
	rows := sql db {
		select from Row limit zone.limit
	} or { []Row{} }
	println(rows.len + user.count())
}
