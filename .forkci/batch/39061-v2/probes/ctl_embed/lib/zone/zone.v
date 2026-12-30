module zone

pub struct Text {
pub:
	text string
}

pub fn read() Text {
	return Text{$embed_file("t.txt").to_string().trim_space()}
}
