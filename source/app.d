import kissat;
import core.stdc.stdio : printf;

// Variables are positive integers; a negative number means "not".
enum A = 1, B = 2, C = 3;

void main()
{
    auto solver = kissat_init();
    scope(exit) kissat_release(solver);

    void addClause(const int[] lits...)
    {
        foreach (lit; lits)
            kissat_add(solver, lit);
        kissat_add(solver, 0);   // 0 ends the clause
    }

    addClause(A, B);      // A or B
    addClause(-A, C);     // A implies C
    addClause(-B, -C);    // not both B and C
    addClause(-B);        // B is false

    // 10 means satisfiable, 20 means unsatisfiable
    if (kissat_solve(solver) != 10)
    {
        printf("no model found\n");
        return;
    }

    foreach (v; [A, B, C])
        printf("%c = %s\n", 'A' + v - 1,
               kissat_value(solver, v) > 0 ? "true".ptr : "false".ptr);
}