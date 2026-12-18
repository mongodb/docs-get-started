# Get Started with the MongoDB Node.js Driver

This guide shows you how to create an application that uses the
MongoDB Node.js driver to connect to a MongoDB cluster hosted on MongoDB Atlas.
The Node.js driver is a library of functions that you can use to connect
to and communicate with MongoDB.

Follow the steps in this guide to connect a sample Node.js application to
a MongoDB Atlas cluster or local MongoDB Server deployment. If you prefer
to use a different driver or programming language to connect to MongoDB,
see the [list of official drivers](https://www.mongodb.com/docs/drivers/).

This app requires Node.js v20.19.0 or later. To see all the Node.js
versions that the Node.js driver supports, see the
[compatibility table](https://www.mongodb.com/docs/drivers/compatibility/?driver-language=javascript&javascript-driver-framework=nodejs).

If you don't already have a running deployment, follow the
[Atlas Get Started](https://www.mongodb.com/docs/get-started/)
guide to create a free deployment.

## Download and Install

### macOS and Linux

1. **Install prerequisites.**

   Ensure that you have the following components installed in your
   development environment:

   - [Node.js v20.19.0 or later](https://nodejs.org/en/download)
   - [npm (Node Package Manager)](https://docs.npmjs.com/downloading-and-installing-node-js-and-npm)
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

   Navigate into the project directory and install dependencies:

   ```bash
   cd docs-get-started/node/hello-world && npm install
   ```

### Windows

1. **Install prerequisites.**

   Ensure that you have the following components installed in your
   development environment:

   - [Node.js v20.19.0 or later](https://nodejs.org/en/download)
   - [npm (Node Package Manager)](https://docs.npmjs.com/downloading-and-installing-node-js-and-npm)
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

   Navigate into the project directory and install dependencies:

   ```powershell
   cd docs-get-started/node/hello-world
   npm install
   ```

After you complete these steps, you have your connection string set in
the `MONGODB_URI` environment variable and a cloned project directory
with the driver dependencies installed.

## Connect to MongoDB

From the `hello-world` directory, run the following command to start
the application:

```
node index.js
```

When you run the application, it inserts a few sample product
documents into the `get_started.products` collection, and then queries
the collection and prints one matching document:

```
{"_id":{"$oid":"..."},"name":"Wireless Mouse","category":"Electronics","price":{"$numberDecimal":"24.99"},"tags":["wireless","usb","ergonomic"]}
```

If you encounter an error or see no output, verify that you set
the `MONGODB_URI` environment variable correctly.

After you complete these steps, you have a working application.
The application uses the driver to connect to your MongoDB
deployment, insert sample data, query it, and print the result.

## Next Steps

Congratulations on completing the quick start tutorial!

In this tutorial, you created a Node.js application that
connects to a MongoDB deployment hosted on MongoDB Atlas.
The application retrieves a document that matches a query.

Learn more about the Node.js driver from the following resources:

- Discover how to configure your MongoDB connection in the
  [Connect to MongoDB](https://www.mongodb.com/docs/drivers/node/current/connect/)
  section.
- Discover how to perform read and write operations in the
  [CRUD Operations](https://www.mongodb.com/docs/drivers/node/current/crud/insert/)
  section.

For more help, see the full
[Get Started with the Node.js Driver](https://www.mongodb.com/docs/drivers/node/current/get-started/)
tutorial in the MongoDB documentation.
