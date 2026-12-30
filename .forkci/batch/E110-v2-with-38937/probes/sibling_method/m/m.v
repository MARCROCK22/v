module m

struct Tool {}

fn (t Tool) first() int {
	return 3
}

const tool = Tool{}

pub struct Box {
pub:
	n int = tool.first()
}
