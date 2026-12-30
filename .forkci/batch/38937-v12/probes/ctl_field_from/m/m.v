module m

struct Tools {
	from fn (int) int = twice
}

fn twice(n int) int {
	return n * 2
}

const tools = Tools{}

pub struct Box {
pub:
	k int
	v int = tools.from(2)
}
