module zone

const data = $embed_file('low.txt')

pub fn text() string {
	return data.to_string().trim_space()
}
