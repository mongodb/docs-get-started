# Get Started with the MongoDB C++ Driver

This guide shows you how to create an application that uses the
C++ driver to connect to a MongoDB cluster hosted on MongoDB
Atlas. The C++ driver is a synchronous API that you can use to
connect to and communicate with MongoDB from your C++
application.

Follow the steps in this guide to connect a sample C++
application to a MongoDB Atlas cluster or local MongoDB Server
deployment.

If you don't already have a running deployment, follow the
[Atlas Get Started](https://www.mongodb.com/docs/get-started/)
guide to create a free deployment.

## Download and Install

### macOS and Linux

1. **Install prerequisites.**

   Ensure that you have the following components installed in your
   development environment.

   On macOS:

   - [CMake 3.15 or later](https://cmake.org/download/)
   - A C++17-compatible compiler
   - [Homebrew](https://brew.sh/)
   - [Atlas CLI](https://www.mongodb.com/docs/atlas/cli/current/install-atlas-cli/) 1.52.0 or later

   On Linux:

   - [CMake 3.15 or later](https://cmake.org/download/)
   - A C++17-compatible compiler
   - [vcpkg](https://github.com/microsoft/vcpkg)
   - [Atlas CLI](https://www.mongodb.com/docs/atlas/cli/current/install-atlas-cli/) 1.52.0 or later

   This app was compiled using the C++17 standard. To build this app, you need a
   C++17-compatible compiler.

2. **Set your connection string.**

   This application connects to the MongoDB deployment specified in the
   `MONGODB_URI` environment variable.

   Choose your deployment type, and then run the commands to retrieve
   your connection string, set it as an environment variable, and verify
   it.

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

4. **Install the C++ driver.**

   This project requires the C++ driver version 4.4 or later. Install it
   by using your platform's package manager.

   On macOS, install the C++ driver with [Homebrew](https://brew.sh/):

   ```bash
   brew install mongo-cxx-driver
   ```

   On most Linux distributions, the packaged version of the C++ driver is
   too old for this sample application. Use vcpkg to install the version
   pinned in the sample application's manifest, replacing `<vcpkg root>`
   with your vcpkg installation path:

   ```bash
   cd docs-get-started/cpp/hello-world
   <vcpkg root>/vcpkg install
   ```

   MongoDB doesn't maintain the Homebrew and vcpkg packages, so they
   might not include the latest release. To build the latest version of
   the C++ driver from source, see
   [Advanced Configuration and Installation Options](https://www.mongodb.com/docs/languages/cpp/cpp-driver/current/connect/advanced-installation/).

5. **Configure and build the application.**

   On macOS, navigate into the project directory, and then configure and
   build the application:

   ```bash
   cd docs-get-started/cpp/hello-world
   cmake -S . -B build
   cmake --build build
   ```

   On Linux, run the following commands to include the vcpkg toolchain
   file. This allows CMake to locate the driver. Replace `<vcpkg root>`
   with your vcpkg installation path.

   ```bash
   cmake -S . -B build -DCMAKE_TOOLCHAIN_FILE=<vcpkg root>/scripts/buildsystems/vcpkg.cmake
   cmake --build build
   ```

### Windows

1. **Install prerequisites.**

   Ensure that you have the following components installed in your
   development environment:

   - [CMake 3.15 or later](https://cmake.org/download/)
   - A C++17-compatible compiler
   - [vcpkg](https://github.com/microsoft/vcpkg)
   - [Atlas CLI](https://www.mongodb.com/docs/atlas/cli/current/install-atlas-cli/) 1.52.0 or later

   This app was compiled using the C++17 standard. To build this app, you need a
   C++17-compatible compiler.

2. **Set your connection string.**

   This application connects to the MongoDB deployment specified in the
   `MONGODB_URI` environment variable.

   Choose your deployment type, and then run the commands to retrieve
   your connection string, set it as an environment variable, and verify
   it.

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

4. **Install the C++ driver.**

   Use vcpkg to install the C++ driver, replacing `<vcpkg root>` with
   your vcpkg installation path:

   ```powershell
   cd docs-get-started/cpp/hello-world
   <vcpkg root>/vcpkg install
   ```

   MongoDB doesn't maintain the vcpkg package, so it might not include
   the latest release. To build the latest version of the C++ driver
   from source, see
   [Advanced Configuration and Installation Options](https://www.mongodb.com/docs/languages/cpp/cpp-driver/current/connect/advanced-installation/).

5. **Configure and build the application.**

   Run the following commands to include the vcpkg toolchain file. This
   allows CMake to locate the driver. Replace `<vcpkg root>` with your
   vcpkg installation path.

   ```powershell
   cmake -S . -B build -DCMAKE_TOOLCHAIN_FILE=<vcpkg root>/scripts/buildsystems/vcpkg.cmake
   cmake --build build --config Release
   ```

After you complete these steps, you have your connection string set in
the `MONGODB_URI` environment variable and the sample application
built.

## Connect to MongoDB

From the `hello-world` directory, run the following command to start
the application.

On macOS and Linux:

```
./build/hello-world
```

On Windows:

```
./build/Release/hello-world.exe
```

When you run the application, it inserts a few sample product
documents into the `get_started.products` collection, and then queries
the collection and prints one matching document:

```
{ "_id" : { "$oid" : "..." }, "name" : "Wireless Mouse", "category" : "Electronics", "price" : { "$numberDecimal" : "24.99" }, "tags" : [ "wireless", "usb", "ergonomic" ] }
```

If you encounter an error or see no output, verify that you set
the `MONGODB_URI` environment variable correctly.

After you complete these steps, you have a working application.
The application uses the driver to connect to your MongoDB
deployment, insert sample data, query it, and print the result.

## Next Steps

Congratulations on completing the tutorial!

In this tutorial, you created a C++ application that
connects to a MongoDB deployment hosted on MongoDB Atlas.
The application inserts sample data, retrieves a document that
matches a query, and prints the result.

Learn more about the C++ driver from the following resources:

- Learn how to perform read operations in the
  [Find Documents](https://www.mongodb.com/docs/languages/cpp/cpp-driver/current/crud/query/find/)
  guide.
- Learn how to perform insert operations in the
  [Insert Documents](https://www.mongodb.com/docs/languages/cpp/cpp-driver/current/crud/insert/)
  guide.
- Learn how to perform update operations in the
  [Update Documents](https://www.mongodb.com/docs/languages/cpp/cpp-driver/current/crud/update/)
  guide.

For more help, see the [full tutorial](https://www.mongodb.com/docs/languages/cpp/cpp-driver/current/get-started/) in the MongoDB
documentation.
