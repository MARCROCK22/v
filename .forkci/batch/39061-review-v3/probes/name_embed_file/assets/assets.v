module assets

pub fn text() string {
	return $embed_file('data.txt').to_string().trim_space()
}
