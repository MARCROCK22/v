module zone

import lib.zone

const data = $embed_file('app.txt')

pub fn text() string {
	return data.to_string().trim_space() + zone.text()
}
