Environment Def:
An Environment means deploying and running our application in different stages for different purposes.

For Streamflix:
1. DEV: Developers deploy new changes and test them.
            Write code → Deploy → Initial testing → Fix bugs

2. TEST: Testers verify whether the application works correctly.
            Detailed testing → Report bugs → Developers fix bugs → Retest

3. PROD: The final application is deployed for real customers.
            Approved application is deployed for real users.
---------------------------------------------------------------------------------------------------------------------
Namespaces Def:
    Namespace is a Kubernetes resource used to logically separate and organize resources within a Kubernetes cluster.
---------------------------------------------------------------------------------

 env:                                                                                             
            - name: MYSQL_ROOT_PASSWORD  # here MYSQL_ROOT_PASSWORD is an default name
              valueFrom:
                secretKeyRef:
                  name: streamflix-dev-secret
                  key: MYSQL_PASSWORD

this is related to mysql pod deployment
here we are using this section in mysql pod because MYSQL_ROOT_PASSWORD is an default name we can call it as environment variable.
we are passing these env variable in mysql container. inside the mysql container we have mysql server. the mysql server will create an admin account(root) in the mysql container. the main use of the admin account is to create the mysql login users and passwords. the admin account grants the permission as well.
1. Create databases.
2. Create tables.
3. Add or delete users.
4. Give permissions to users.
5. Change database settings.

---------------------------------------------------------------------------------------------------------------------

service principle: in simple it will recognize the application which permission the application has and acts according to that.
