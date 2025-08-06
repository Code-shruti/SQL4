SQL*Plus: Release 10.2.0.1.0 - Production on Wed Aug 6 08:34:47 2025
lec =5/08/25
Copyright (c) 1982, 2005, Oracle.  All rights reserved.


Connected to:
Oracle Database 10g Enterprise Edition Release 10.2.0.1.0 - Production
With the Partitioning, OLAP and Data Mining options

SQL> set pages 100 lines 100
SQL> select * from emp;

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO
---------- ---------- --------- ---------- --------- ---------- ---------- ----------
      7369 SMITH      CLERK           7902 17-DEC-80        800                    20
      7499 ALLEN      SALESMAN        7698 20-FEB-81       1600        300         30
      7521 WARD       SALESMAN        7698 22-FEB-81       1250        500         30
      7566 JONES      MANAGER         7839 02-APR-81       2975                    20
      7654 MARTIN     SALESMAN        7698 28-SEP-81       1250       1400         30
      7698 BLAKE      MANAGER         7839 01-MAY-81       2850                    30
      7782 CLARK      MANAGER         7839 09-JUN-81       2450                    10
      7788 SCOTT      ANALYST         7566 19-APR-87       3000                    20
      7839 KING       PRESIDENT            17-NOV-81       5000                    10
      7844 TURNER     SALESMAN        7698 08-SEP-81       1500          0         30
      7876 ADAMS      CLERK           7788 23-MAY-87       1100                    20
      7900 JAMES      CLERK           7698 03-DEC-81        950                    30
      7902 FORD       ANALYST         7566 03-DEC-81       3000                    20
      7934 MILLER     CLERK           7782 23-JAN-82       1300                    10

14 rows selected.

SQL> select ename where ename like 'A%';
select ename where ename like 'A%'
             *
ERROR at line 1:
ORA-00923: FROM keyword not found where expected


SQL> ed
Wrote file afiedt.buf

  1* select ename from emp where ename like 'A%'
SQL> /

ENAME
----------
ALLEN
ADAMS

SQL>  --name not starts with A and they not working in deptno(10,20)
SQL> SELECT * FROM EMP WHERE ENAME NOT LIKE'A%' AND DEPTNO NOT IN(10,20);

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO
---------- ---------- --------- ---------- --------- ---------- ---------- ----------
      7521 WARD       SALESMAN        7698 22-FEB-81       1250        500         30
      7654 MARTIN     SALESMAN        7698 28-SEP-81       1250       1400         30
      7698 BLAKE      MANAGER         7839 01-MAY-81       2850                    30
      7844 TURNER     SALESMAN        7698 08-SEP-81       1500          0         30
      7900 JAMES      CLERK           7698 03-DEC-81        950                    30

SQL> 
SQL> -- in name A present at second position
SQL> SELECT ENAME FROM EMP WHERE ENAME LIKE '-A%';

no rows selected

SQL> ed
Wrote file afiedt.buf

  1* SELECT ENAME FROM EMP WHERE ENAME LIKE '_A%'
SQL> /

ENAME
----------
WARD
MARTIN
JAMES

SQL> --waqtd employee name,sal,if employee name  starts with $
SQL> SELECT ENAME,SAL FROM EMP WHERE ENAME LIKE '$%'
  2  ;

no rows selected

SQL> --waqtd name job if name starts with %
SQL> SELECT ENAME,JOB FROM EMP WHERE ENAME LIKE '%%';

ENAME      JOB
---------- ---------
SMITH      CLERK
ALLEN      SALESMAN
WARD       SALESMAN
JONES      MANAGER
MARTIN     SALESMAN
BLAKE      MANAGER
CLARK      MANAGER
SCOTT      ANALYST
KING       PRESIDENT
TURNER     SALESMAN
ADAMS      CLERK
JAMES      CLERK
FORD       ANALYST
MILLER     CLERK

14 rows selected.

SQL> --in above we have to convert wildcard character into special character that is known as escape

SQL> --now % wild card character we convert it into special character
SQL> --name starts with %
SQL> SELECT * FROM EMP WHERE ENAME LIKE '!%%' ESCAPE '!';

no rows selected

SQL> --waqtd all detail of employee where name starting second chara is _
SQL> SELECT * FROM EMP WHERE ENAME LIKE '_!_%';

no rows selected

SQL> ED
Wrote file afiedt.buf

  1* SELECT * FROM EMP WHERE ENAME LIKE '_!_%' ESCAPE'!'
SQL> /

no rows selected

SQL> --list employee name if name having % in it
SQL> SELECT ENAME FROM EMP WHERE ENAME LIKE '%!%%' ESCAPE '!';

no rows selected

SQL> --waqtd employename & job if name starts with _ & ends with %
SQL> SELECT ENAME,JOB FROM EMP WHERE ENAME LIKE '!_%!%' escape '!';

no rows selected

SQL> --waqtd employe name job salary if name having atleast one 'A'
SQL> SELECT ENAME JOB SAL WHERE ENAME LIKE '%A%;
ERROR:
ORA-01756: quoted string not properly terminated


SQL> ED
Wrote file afiedt.buf

  1* SELECT ENAME JOB SAL WHERE ENAME LIKE '%A%';
SQL> /
SELECT ENAME JOB SAL WHERE ENAME LIKE '%A%';
                 *
ERROR at line 1:
ORA-00923: FROM keyword not found where expected


SQL> SELECT JOB,SAL,ENAME FROM EMP WHERE ENAME LIKE '%A%';

JOB              SAL ENAME
--------- ---------- ----------
SALESMAN        1600 ALLEN
SALESMAN        1250 WARD
SALESMAN        1250 MARTIN
MANAGER         2850 BLAKE
MANAGER         2450 CLARK
CLERK           1100 ADAMS
CLERK            950 JAMES

7 rows selected.

SQL> --list the name having exactly one A
SQL> SELECT * FROM EMP WHERE ENAME LIKE '%A%' AND ENAME NOT LIKE '%A%A%';

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO
---------- ---------- --------- ---------- --------- ---------- ---------- ----------
      7499 ALLEN      SALESMAN        7698 20-FEB-81       1600        300         30
      7521 WARD       SALESMAN        7698 22-FEB-81       1250        500         30
      7654 MARTIN     SALESMAN        7698 28-SEP-81       1250       1400         30
      7698 BLAKE      MANAGER         7839 01-MAY-81       2850                    30
      7782 CLARK      MANAGER         7839 09-JUN-81       2450                    10
      7900 JAMES      CLERK           7698 03-DEC-81        950                    30

6 rows selected.

SQL> --waqtd employee name name having atleast two A and at most six A
SQL> SELECT ENAME FROM EMP
  2  WHERE 
  3  ENAME LIKE '%A%A%' AND ENAME NOT LIKE '%A%A%A%A%A%A%A%';

ENAME
----------
ADAMS

SQL> --atmost two A

  1* SELECT * FROM EMP WHERE ENAME LIKE '%A%' OR ENAME LIKE '%A%A%' AND ENAME NOT LIKE '%A%A%A%'
SQL> /

     EMPNO ENAME      JOB              MGR HIREDATE         SAL       COMM     DEPTNO
---------- ---------- --------- ---------- --------- ---------- ---------- ----------
      7499 ALLEN      SALESMAN        7698 20-FEB-81       1600        300         30
      7521 WARD       SALESMAN        7698 22-FEB-81       1250        500         30
      7654 MARTIN     SALESMAN        7698 28-SEP-81       1250       1400         30
      7698 BLAKE      MANAGER         7839 01-MAY-81       2850                    30
      7782 CLARK      MANAGER         7839 09-JUN-81       2450                    10
      7876 ADAMS      CLERK           7788 23-MAY-87       1100                    20
      7900 JAMES      CLERK           7698 03-DEC-81        950                    30

7 rows selected.

SQL> 