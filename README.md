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

---------------------------------------------------------------------------------------------------------------------

MySQL on Kubernetes: PV, PVC and Azure Disk Explained
A simple summary of how MySQL stores its data on an Azure disk in Kubernetes.
1. The problem
A container’s own storage is temporary. If the pod is deleted, everything inside it is lost. MySQL would lose all its databases.

2. The solution: keep data on an Azure disk
The data should live on an Azure disk, outside the pod, so it survives restarts.

3. What each part is
Azure disk: the real storage in Azure (think of it as a pendrive).
PV (PersistentVolume): Kubernetes’ entry card for that disk. It holds the disk ID, size, and rules.
PVC (PersistentVolumeClaim): the pod’s request for storage (“I need at least 5 GB”).
/var/lib/mysql: just a folder path in the container, where the disk is plugged in. It stores nothing itself.
The chain: Pod → PVC → PV → Azure disk

4. Why mount at /var/lib/mysql?
MySQL always writes its data to /var/lib/mysql (its default data folder). If you plug the disk into that exact folder, everything MySQL saves goes onto the Azure disk automatically.

5. What is stored there?
MySQL’s physical files: your databases, tables, users, and logs. These are real files saved on the disk. Your records live inside them.

7. Size rules
. The PVC’s request is a minimum. A PVC asking for 5 GB can bind to a 10 GB PV and gets the whole PV.
. One PV binds to only one PVC, so the extra space can’t be shared.
. The PV’s capacity number is just a label. It doesn’t shrink the real disk. If you make a 50 GB disk and write 10 GB in the PV, the disk is still really 50 GB.
. So always write the real disk size in the PV, so Kubernetes shows the truth.

One-line summary
Azure disk holds the data, PV tells Kubernetes the disk exists, PVC asks for it, and mounting it at /var/lib/mysql makes MySQL save its files on that disk.
----------------------------------------------------------------------------------------------------------------------------