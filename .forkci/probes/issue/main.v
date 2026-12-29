import toml
import value { Value }

fn main() {
	mut x := Value{}
	x = Value{
		n: 1
	}
	println(x)
	println(toml.parse_text('a = 1')!.value('a').int())
}
