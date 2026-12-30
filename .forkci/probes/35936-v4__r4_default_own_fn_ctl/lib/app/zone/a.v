module zone

fn own_only() int {
	return 9
}

pub struct Opt {
pub:
	n int = zone.own_only()
}
