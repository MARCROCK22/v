import toml
import value { Value }

x := Value{}
println(x.n)
println(toml.parse_text('a = 1')!.value('a').int())
