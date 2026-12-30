using ExplicitImports
using SolverBenchmark
using Test

# Qualified accesses to names that upstream does not export or declare public.
# Each name carries its owning module in a comment.
const NON_PUBLIC_QUALIFIED = (
    :File,                # CSV (not declared public in CSV 0.10)
    :write,               # CSV (not declared public in CSV 0.10)
    :solutionstep,        # GeometricIntegratorsBase
    :solver,              # GeometricIntegratorsBase
    :solverstate,         # GeometricIntegratorsBase
    :compute_initial_q,   # GeometricProblems.TodaLattice
    :default_parameters,  # GeometricProblems.{DoublePendulum, LotkaVolterra2d, LotkaVolterra4d, TodaLattice}
    :exact_solution_q,    # GeometricProblems.HarmonicOscillator
    :p₀,                  # GeometricProblems.DoublePendulum
    :p₀_iode,             # GeometricProblems.Pendulum
    :x₀,                  # GeometricProblems.Pendulum
    :θ₀,                  # GeometricProblems.DoublePendulum
    :catch_exceptions,    # Logging (not declared public in Julia 1.12)
    :handle_message,      # Logging (not declared public in Julia 1.12)
    :min_enabled_level,   # Logging (not declared public in Julia 1.12)
    :shouldlog,           # Logging (not declared public in Julia 1.12)
    :isconverged,         # SimpleSolvers
    :iteration_number     # SimpleSolvers
)

# `src/SolverBenchmark.jl` relies on unqualified `using` statements, so
# `no_implicit_imports` is disabled.
test_explicit_imports(SolverBenchmark;
    no_implicit_imports = false,
    all_qualified_accesses_are_public = (; ignore = NON_PUBLIC_QUALIFIED))
