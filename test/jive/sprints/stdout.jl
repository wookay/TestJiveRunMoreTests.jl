using Jive
@If VERSION >= v"1.6" module test_jive_sprints_stdout

using Test
using Jive

@test @sprint_plain(print(get(stdout, :color, true))) == "false"
if stdout isa Base.TTY
    @test @sprint_colored(print(get(stdout, :color, false))) == "true"
end

end # module test_jive_sprints_stdout
