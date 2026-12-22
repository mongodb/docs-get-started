# Get Started with the MongoDB PHP Library

This guide shows you how to create an application that uses the
MongoDB PHP Library to connect to a MongoDB cluster hosted on MongoDB
Atlas.

Follow the steps in this guide to connect a sample PHP
application to a MongoDB Atlas cluster or local MongoDB Server
deployment. If you prefer to use a different driver or programming
language to connect to MongoDB, see the
[list of official drivers](https://www.mongodb.com/docs/drivers/).

This app requires PHP 8.2 or later. To see all the PHP versions that
the PHP library supports, see the
[compatibility table](https://www.mongodb.com/docs/drivers/compatibility/?driver-language=php).

If you don't already have a running deployment, follow the
[Atlas Get Started](https://www.mongodb.com/docs/get-started/)
guide to create a free deployment.

## Download and Install

### macOS and Linux

1. **Install prerequisites.**

   Ensure that you have the following components installed in your
   development environment:

   - [PHP 8.2 or later](https://www.php.net/manual/en/install.php)
   - [Composer 2.11 or later](https://getcomposer.org/download/)
   - [PIE 1.4 or later](https://github.com/php/pie)
   - [Atlas CLI](https://www.mongodb.com/docs/atlas/cli/current/install-atlas-cli/) 1.52.0 or later
   - The `unzip` utility, or the PHP `zip` extension
     (`php-zip` on Debian and Ubuntu)

2. **Set your connection string.**

   This application connects to the MongoDB deployment specified in the
   `MONGODB_URI` environment variable.

   Choose your deployment type, and then run the commands to retrieve
   your connection string, set it as an environment variable, and verify
   it:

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

3. **Install the PHP extension.**

   The `mongodb` extension is a native PHP extension, so Composer can't
   install it for you. Run the following command to install the
   extension by using PIE:

   ```bash
   pie install mongodb/mongodb-extension:^2.5
   ```

4. **Clone the sample application.**

   You can download the sample application from the
   [docs-get-started](https://github.com/mongodb/docs-get-started)
   repository. Run the following command to clone this repo:

   ```bash
   git clone https://github.com/mongodb/docs-get-started
   ```

5. **Install dependencies.**

   Navigate into the project directory and install dependencies:

   ```bash
   cd docs-get-started/php/hello-world
   composer install
   ```

### Windows

1. **Install prerequisites.**

   Ensure that you have the following components installed in your
   development environment:

   - [PHP 8.2 or later](https://www.php.net/manual/en/install.php)
   - [Composer 2.11 or later](https://getcomposer.org/download/)
   - [PIE 1.4 or later](https://github.com/php/pie)
   - [Atlas CLI](https://www.mongodb.com/docs/atlas/cli/current/install-atlas-cli/) 1.52.0 or later

2. **Set your connection string.**

   This application connects to the MongoDB deployment specified in the
   `MONGODB_URI` environment variable.

   Choose your deployment type, and then run the commands to retrieve
   your connection string, set it as an environment variable, and verify
   it:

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

3. **Install the PHP extension.**

   The `mongodb` extension is a native PHP extension, so Composer can't
   install it for you. On Windows, PIE is distributed as a PHAR rather
   than an executable. From the directory that contains `pie.phar`, run
   the following command to install the extension:

   ```powershell
   php pie.phar install mongodb/mongodb-extension:^2.5
   ```

4. **Clone the sample application.**

   You can download the sample application from the
   [docs-get-started](https://github.com/mongodb/docs-get-started)
   repository. Run the following command to clone this repo:

   ```powershell
   git clone https://github.com/mongodb/docs-get-started
   ```

5. **Install dependencies.**

   Navigate into the project directory and install dependencies:

   ```powershell
   cd docs-get-started/php/hello-world
   composer install
   ```

After you complete these steps, you have your connection string set in
the `MONGODB_URI` environment variable and a cloned project directory
with the library dependencies installed.

## Connect to MongoDB

From the `hello-world` directory, run the following command to start
the application:

```
php src/HelloWorld.php
```

When you run the application, it inserts a few sample product
documents into the `get_started.products` collection, and then
queries the collection and prints one matching document:

```
{"_id":{"$oid":"..."},"name":"Wireless Mouse","category":"Electronics","price":{"$numberDecimal":"24.99"},"tags":["wireless","usb","ergonomic"]}
```

If you encounter an error or see no output, verify that you set
the `MONGODB_URI` environment variable correctly.

After you complete these steps, you have a working application.
The application uses the library to connect to your MongoDB
deployment, insert sample data, query it, and print the result.

## Next Steps

Congratulations on completing the tutorial!

In this tutorial, you created a PHP application that
connects to a MongoDB deployment hosted on MongoDB Atlas.
The application inserts sample data, retrieves a document that
matches a query, and prints the result.

Learn more about the MongoDB PHP Library from the following resources:

- Learn how to configure your MongoDB connection in the
  [Connect to MongoDB](https://www.mongodb.com/docs/php-library/current/connect/)
  section.
- Learn how to perform read and write operations in the
  [CRUD Operations](https://www.mongodb.com/docs/php-library/current/crud/insert/)
  section.

## Troubleshooting

This section addresses issues that you might encounter when installing the
MongoDB PHP Library and its dependencies.

### PIE Fails to Download the Extension

PIE downloads the extension over HTTPS, which requires the
`openssl` extension. If `pie install` fails with a download
or TLS error, run the following command to confirm that
`openssl` is enabled:

```bash
php --ri openssl
```

If the output shows `Extension 'openssl' not present.`, find your
configuration file:

```bash
php --ini
```

Open the file listed as `Loaded Configuration File` in a text
editor, and then remove the leading semicolon from the
following line:

```ini
extension=openssl
```

Save the file, and then run the install command again.

### Connection Fails with "SSL not enabled in this build"

MongoDB Atlas requires TLS. If connecting fails with `Can't
create SSL client, SSL not enabled in this build`, the
extension lacks TLS support. This can happen on Linux when
the OpenSSL development headers are missing at build time.
The extension still compiles, installs, and loads, so
`php --ri mongodb` reports it, but it cannot connect.

Run the following command to verify the extension's SSL
configuration:

```bash
php --ri mongodb | grep SSL
```

If the output shows `libmongoc SSL => disabled`, install the
OpenSSL development headers, and then rebuild the extension:

```bash
sudo apt-get install libssl-dev
pie install --force mongodb/mongodb-extension:^2.5
```

`php --ri mongodb | grep SSL` should now report
`libmongoc SSL => enabled`.

### PHP Headers Not Found

You might see a header file error that resembles the following output
when you install the extension:

```
/Users/<username>/.pie/php8.5_<hash>/vendor/mongodb/mongodb-extension/mongodb-2.5.10/phongo.c:24:10: fatal error: 'php.h' file not found
   24 | #include <php.h>
      |          ^~~~~~~
```

This error indicates that the PHP build system cannot find the necessary
headers. All PHP extensions require headers to compile, and those
headers must correspond to the PHP runtime for which you use the
extension. The `phpize` command, which PIE invokes, usually ensures that
the extension builds with the correct headers.

If you install a PHP runtime, the corresponding headers are not always
available automatically. On many Linux distributions, headers are
published in a separate `php-dev` or `php-devel` package. On macOS, the
default PHP runtime does not include headers. Install PHP and its
headers by using [Homebrew](https://brew.sh/).

### Multiple PHP Runtimes Installed

If your system has multiple versions of PHP installed, PIE installs the
extension into the PHP runtime that you use to run PIE. Each PHP
runtime can also have a separate `php.ini` file for each server
application programming interface (SAPI), such as FPM and CLI. If you
installed the extension but it is not available at runtime, confirm
that you ran PIE with the correct PHP runtime and that you modified the
correct `php.ini` file.

To install the extension for a different PHP runtime on Linux or macOS,
run PIE with the `--with-php-config` option and the path to the
`php-config` command for that runtime:

```bash
pie install \
  --with-php-config=<path to php-config> \
  mongodb/mongodb-extension:^2.5
```

To see which `php.ini` file a PHP runtime uses, view the output of
[phpinfo()](https://www.php.net/manual/en/function.phpinfo.php) for that
SAPI. You can also use
[php_ini_loaded_file()](https://www.php.net/manual/en/function.php-ini-loaded-file.php)
and
[php_ini_scanned_files()](https://www.php.net/manual/en/function.php-ini-scanned-files.php)
to determine which INI files PHP has loaded.

### Loading an Incompatible DLL on Windows

On Windows, PIE downloads a precompiled DLL and places it in the
extensions directory of the PHP runtime that you use to run PIE. Windows
binaries are available for several combinations of PHP version, thread
safety setting (TS or NTS), and architecture (x86 or x64). If the DLL
does not match your PHP runtime, PHP fails to load the extension and
displays a warning that resembles the following output:

```
PHP Warning:  PHP Startup: Unable to load dynamic library 'mongodb'
```

Confirm that the DLL corresponds to the following PHP runtime
properties:

- PHP version (`PHP_VERSION`)
- Thread safety (`PHP_ZTS`)
- Architecture (`PHP_INT_SIZE`)

You can also infer these properties from
[phpinfo()](https://www.php.net/manual/en/function.phpinfo.php). If your
system has multiple PHP runtimes installed, view the `phpinfo()` output
for the correct environment.

To install the extension for a different PHP runtime, run PIE with the
`--with-php-path` option and the path to the `php.exe` file for that
runtime:

```powershell
php pie.phar install `
  --with-php-path=<path to php.exe> `
  mongodb/mongodb-extension:^2.5
```

For more help, see the full
[Get Started with the MongoDB PHP Library](https://www.mongodb.com/docs/php-library/current/get-started/)
tutorial in the MongoDB documentation.
