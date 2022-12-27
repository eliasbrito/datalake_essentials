# Data Lake Foundation #

## Summary

1. **Purpose**.
	(What is the main function, thr reason for the program?)
2. **Environment**.
	(On what machines, hardware configurations, and operating system configurations will it run?)
3. **Domain and range**.
	(What domain of input is valid? What range of output ca legitimaly appear?)
4. **Functions realize and algorithms used**.
	(Precisely what does it do?)
5. **Input-output formats**.
	(precise and complete.)
6. **Operating instructions**.
	(including normal and abnormal ending behavior, as seen at the console and on the outputs)
7. **Options**.
	(What choices does the user have about functions? Exactly how are those choices specified?)
8. **Running time**.
	(How long does it take do to a problem of specified size on a specifies configuration?)
9. **Accurary and checking**.
	(How precise are the answers expected to be? What means of checkin accurary are incorporated?)

## **1 - Purpose**

This project has a set of modules for creating the infrastructure of a DataLake. Among these modules we have the following resources:

* Storage Layer
* Processing Layer
* Ocherstration Layer
* Visualization Layer
* Security Layer 

The modules are capable of loading multiple resources into DataLake, removing the complexity of uploading individual resources, and only need to pass a few parameters to create the resources. 

## Reference Architecture
![alt text](arquitetura.png)

## Important Notes
#### Unexpected changes during plan and apply
Unexpected changes during plan and implementation
When configuring modules for "create before destroy" behavior, any change to a rule will cause a new group to be created with all the new rules. This can make a small change seem like a big one, but it is intentional and should not cause concern.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0.0 |
