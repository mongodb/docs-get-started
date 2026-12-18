# Get Started with PyMongo

This guide shows you how to create an application that uses
PyMongo to connect to a MongoDB cluster hosted on MongoDB
Atlas. PyMongo is a Python package that you can use to connect
to and communicate with MongoDB.

Follow the steps in this guide to connect a sample Python
application to a MongoDB Atlas cluster or local MongoDB Server
deployment. If you prefer to use a different driver or programming
language to connect to MongoDB, see the
[list of official drivers](https://www.mongodb.com/docs/drivers/).

This app requires Python 3.11 or later. To see all the Python versions
that PyMongo supports, see the
[compatibility table](https://www.mongodb.com/docs/drivers/compatibility/?driver-language=python&python-driver-framework=pymongo).

If you don't already have a running deployment, follow the
[Atlas Get Started](https://www.mongodb.com/docs/get-started/)
guide to create a free deployment.

## Download and Install

### macOS and Linux

1. **Install prerequisites.**

   Ensure that you have the following components installed in your
   development environment:

   - [Python 3.11 or later](https://www.python.org/downloads/)
   - [pip](https://pip.pypa.io/en/stable/installation/)
   - [Atlas CLI](https://www.mongodb.com/docs/atlas/cli/current/install-atlas-cli/) 1.52.0 or later

2. **Set your connection string.**

   This application connects to the MongoDB deployment specified in the
   `MONGODB_URI` environment variable.

   Choose your deployment type, then run the commands to retrieve your
   connection string, set it as an environment variable, and verify it:

   For a local deployment:

   ```bash
   export MONGODB_URI=$(atlas local connect \
     <deploymentName> --connectWith connectionString)
   echo $MONGODB_URI
   ```

   For a cloud deployment:

   ```bash
   export MONGODB_URI=$(atlas clusters connect \
     <deploymentName> --connectWith connectionString)
   echo $MONGODB_URI
   ```

   The connection string that this command returns doesn't include
   database user credentials. Before you run the application, add your
   username and password to the `MONGODB_URI` value in the format
   `mongodb+srv://<username>:<password>@<cluster-address>`. Use the
   database user that you created in the Atlas Get Started guide.

   If you completed the
   [Atlas Get Started](https://www.mongodb.com/docs/get-started/) guide,
   your deployment is named `myDeployment`. Replace `<deploymentName>`
   with `myDeployment`.

3. **Clone the sample application.**

   You can download the sample application from the
   [docs-get-started](https://github.com/mongodb/docs-get-started)
   repository. Run the following command to clone this repo:

   ```bash
   git clone https://github.com/mongodb/docs-get-started
   ```

4. **Install dependencies.**

   Navigate into the project directory, create and activate a virtual
   environment, then install dependencies:

   ```bash
   cd docs-get-started/python/hello-world
   python3 -m venv venv
   source venv/bin/activate
   python3 -m pip install -r requirements.txt
   ```

### Windows

1. **Install prerequisites.**

   Ensure that you have the following components installed in your
   development environment:

   - [Python 3.11 or later](https://www.python.org/downloads/)
   - [pip](https://pip.pypa.io/en/stable/installation/)
   - [Atlas CLI](https://www.mongodb.com/docs/atlas/cli/current/install-atlas-cli/) 1.52.0 or later

2. **Set your connection string.**

   This application connects to the MongoDB deployment specified in the
   `MONGODB_URI` environment variable.

   Choose your deployment type, then run the commands to retrieve your
   connection string, set it as an environment variable, and verify it:

   For a local deployment:

   ```powershell
   $env:MONGODB_URI = atlas local connect `
     <deploymentName> --connectWith connectionString
   echo $env:MONGODB_URI
   ```

   For a cloud deployment:

   ```powershell
   $env:MONGODB_URI = atlas clusters connect `
     <deploymentName> --connectWith connectionString
   echo $env:MONGODB_URI
   ```

   The connection string that this command returns doesn't include
   database user credentials. Before you run the application, add your
   username and password to the `MONGODB_URI` value in the format
   `mongodb+srv://<username>:<password>@<cluster-address>`. Use the
   database user that you created in the Atlas Get Started guide.

   If you completed the
   [Atlas Get Started](https://www.mongodb.com/docs/get-started/) guide,
   your deployment is named `myDeployment`. Replace `<deploymentName>`
   with `myDeployment`.

3. **Clone the sample application.**

   You can download the sample application from the
   [docs-get-started](https://github.com/mongodb/docs-get-started)
   repository. Run the following command to clone this repo:

   ```powershell
   git clone https://github.com/mongodb/docs-get-started
   ```

4. **Install dependencies.**

   Navigate into the project directory, create and activate a virtual
   environment, then install dependencies:

   ```powershell
   cd docs-get-started/python/hello-world
   python3 -m venv venv
   . venv\Scripts\activate
   python3 -m pip install -r requirements.txt
   ```

After you complete these steps, you have your connection string set in
the `MONGODB_URI` environment variable and a cloned project directory
with the driver dependencies installed.

## Connect to MongoDB

From the `hello-world` directory, run the following command to start
the application:

```
python3 main.py
```

When you run the application, it inserts a few sample product
documents into the `get_started.products` collection, and then
queries the collection and prints one matching document:

```
{"_id": {"$oid": "..."}, "name": "Wireless Mouse", "category": "Electronics", "price": {"$numberDecimal": "24.99"}, "tags": ["wireless", "usb", "ergonomic"]}
```

If you encounter an error or see no output, verify that you set
the `MONGODB_URI` environment variable correctly.

After you complete these steps, you have a working application.
The application uses the driver to connect to your MongoDB
deployment, insert sample data, query it, and print the result.

## Next Steps

Congratulations on completing the tutorial!

In this tutorial, you created a Python application that
connects to a MongoDB deployment hosted on MongoDB Atlas.
The application inserts sample data, retrieves a document that
matches a query, and prints the result.

Learn more about PyMongo from the following resources:

- Learn how to insert documents in the
  [Insert Documents](https://www.mongodb.com/docs/languages/python/pymongo-driver/current/crud/insert/)
  section.
- Learn how to find documents in the
  [Query](https://www.mongodb.com/docs/languages/python/pymongo-driver/current/crud/query/)
  section.
- Learn how to update documents in the
  [Update Documents](https://www.mongodb.com/docs/languages/python/pymongo-driver/current/crud/update/)
  section.
- Learn how to delete documents in the
  [Delete Documents](https://www.mongodb.com/docs/languages/python/pymongo-driver/current/crud/delete/)
  section.

For more help, see the full
[Get Started with PyMongo](https://www.mongodb.com/docs/languages/python/pymongo-driver/current/get-started/)
tutorial in the MongoDB documentation.
