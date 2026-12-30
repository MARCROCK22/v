module shop

fn same(value string) string {
	return value
}

pub struct Item {
pub:
	text string = same('item')
}

pub fn read() string {
	items := map[string]Item{}
	return items['a'].text
}
