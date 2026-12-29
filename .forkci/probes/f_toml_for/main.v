import toml
import value { Value }

struct S {
	a int
}

fn main() {
	println(toml.parse_text('a = 1')!.value('a').int())
	$for f in S.fields {
		v := Value{}
		println(v.n)
	}
}
