module zone

import lib.zone as outer

const data = $embed_file('app.txt')

pub fn text() string {
	return data.to_string().trim_space() + outer.text()
}
