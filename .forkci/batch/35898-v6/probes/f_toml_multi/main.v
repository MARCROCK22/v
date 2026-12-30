import toml
import value { Value }

type Sw = int | string | bool

fn main() {
	println(toml.parse_text('a = 1')!.value('a').int())
	x := Sw('a')
	match x {
		int, string {
			v := Value{}
			println(v.n)
		}
		bool {}
	}
}
