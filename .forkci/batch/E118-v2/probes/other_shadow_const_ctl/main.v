import calc as c

struct Local {
	inc fn (int) int @[required]
}

fn main() {
	local := Local{
		inc: fn (n int) int {
			return n + 1
		}
	}
	println(local.inc(4))
	println(c.size)
}
