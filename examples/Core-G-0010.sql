-- Core G-0010: Always format database code consistently.

begin
for r in (select empno from emp where comm is null) loop
update emp set comm = 0 where empno = r.empno;
end loop;
end;
