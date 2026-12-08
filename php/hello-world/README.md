# Get Started with the MongoDB PHP Library

This sample application connects to a MongoDB deployment, seeds a small
set of sample product documents, and retrieves one of them. Because the
app inserts its own data, you don't need to load an external dataset.

## Prerequisites

Before you begin, complete the [Atlas Get Started guide](https://www.mongodb.com/docs/get-started/)
to create a free Atlas deployment and save your database user
credentials.

You also need the following components installed in your development environment:

- PHP version 8.2 or later
- Composer version 2.11 or later
- PIE version 1.4 or later

The commands in this guide assume a Bash compatible shell.

## Installation

Clone this repository:

```bash
git clone https://github.com/mongodb/docs-get-started
```

### Install the MongoDB PHP Extension

The `mongodb` extension is a native PHP extension, so Composer can't
install it for you. Install it with PIE:

```bash
pie install mongodb/mongodb-extension:2.5.10
```

On Windows, PIE is distributed as a PHAR rather than an executable, so
run it through `php` from the directory containing `pie.phar`:

```bash
php pie.phar install mongodb/mongodb-extension:2.5.10
```

PIE requires elevated privileges to write the extension into your PHP
installation, so it might prompt you for your password.

On success, PIE prints a line confirming the extension is loaded,
followed by the path to your PHP binary:

```
✅ Extension is enabled and loaded in <path to your PHP binary>
```

Verify that the extension is enabled:

```bash
php --ri mongodb
```

For more details, see the
[PHP library installation guide](https://www.mongodb.com/docs/php-library/current/get-started/).

### Install the Project Dependencies

Navigate into the `php/hello-world` project directory and install the
MongoDB PHP library with Composer:

```bash
cd docs-get-started/php/hello-world
composer install
```

## Connect to MongoDB

Set your connection string as an environment variable, replacing
`<connection string uri>` with your connection string:

```bash
export MONGODB_URI="<connection string uri>"
```

## Run the Application

```bash
php src/HelloWorld.php
```

When you run the app, it inserts a few product documents into the
`get_started.products` collection, then queries and prints one of them:

```
{"_id":{"$oid":"..."},"name":"Wireless Mouse","category":"Electronics","price":{"$numberDecimal":"24.99"},"tags":["wireless","usb","ergonomic"]}
```

If you encounter an error or see no output, verify that you set the
`MONGODB_URI` environment variable correctly.

## Troubleshooting

This section addresses issues that you might encounter when installing the
MongoDB PHP Library and its dependencies.

### PIE fails to download the extension

PIE downloads the extension over HTTPS, which requires the `openssl`
extension. If `pie install` fails with a download or TLS error, confirm
that `openssl` is enabled:

```bash
php --ri openssl
```

If the output says `Extension 'openssl' not present.`, find your
configuration file:

```bash
php --ini
```

Open the file listed as `Loaded Configuration File` in a text editor. On
Windows, you can use Notepad. Find the following line:

```ini
;extension=openssl
```

Remove the leading semicolon so that it reads:

```ini
extension=openssl
```

Save the file, then run the install command again.

### Connection fails with "SSL not enabled in this build"

Atlas requires TLS. If connecting fails with
`Can't create SSL client, SSL not enabled in this build`, the extension
was built without TLS support. This can happen on Linux when the OpenSSL
development headers are missing at build time: the extension still
compiles, installs, and loads, so `php --ri mongodb` reports it, but it
cannot connect.

Check how the extension was built:

```bash
php --ri mongodb | grep SSL
```

If it reports `libmongoc SSL => disabled`, install the OpenSSL
development headers:

```bash
sudo apt-get install libssl-dev
```

Then rebuild the extension:

```bash
pie install --force mongodb/mongodb-extension:2.5.10
```

`php --ri mongodb | grep SSL` should now report
`libmongoc SSL => enabled`.

### PHP headers not found

You might see a header file error that resembles the following output
when you install the extension:

```
/private/tmp/pear/install/mongodb/php_phongo.c:24:10: fatal error: 'php.h' file not found

#include <php.h>
         ^~~~~~~
```

This error indicates that PHP's build system cannot find the necessary
headers. All PHP extensions require headers to compile, and those
headers must correspond to the PHP runtime for which you use the
extension. The `phpize` command, which PIE invokes, usually ensures that
the extension builds with the correct headers.

If you install a PHP runtime, the corresponding headers are not always
automatically available. On many Linux distributions, headers are
published under a separate `php-dev` or `php-devel` package. On macOS,
the default PHP runtime does not include headers. Install PHP and its
headers by using [Homebrew](https://brew.sh/).

### Multiple PHP runtimes installed

If your system has multiple versions of PHP installed, each version has
its own `pie` and `phpize` commands. Each PHP runtime might also have a
separate `php.ini` file for each server application programming interface
(SAPI), such as FPM and CLI. If you installed the extension but it is not
available at runtime, ensure that you use the correct `pie` command and
modify the appropriate `php.ini` file.

To see which `php.ini` file a PHP runtime uses, view the output of
[phpinfo()](https://www.php.net/manual/en/function.phpinfo.php) for that
SAPI. You can also use
[php_ini_loaded_file()](https://www.php.net/manual/en/function.php-ini-loaded-file.php)
and
[php_ini_scanned_files()](https://www.php.net/manual/en/function.php-ini-scanned-files.php)
to determine which INI files PHP has loaded.

To debug issues when the extension is not loaded, you can use the
`detect-extension` script in the library's `tools` directory. The script
finds potential issues and provides installation instructions for your
system. After you install the project dependencies with Composer, run the
script from the project directory:

```bash
php vendor/mongodb/mongodb/tools/detect-extension.php
```

To check the configuration for a web server SAPI, include the file in a
script that the web server can access, and then open it in your browser.
Wrap the script in `<pre>` tags to format its output:

```php
<pre><?php require(...); ?></pre>
```

### Loading an incompatible DLL on Windows

Windows binaries are available for several combinations of PHP version,
thread safety setting (TS or NTS), and architecture (x86 or x64). If the
extension DLL does not match your PHP runtime, PHP fails to load the
extension and displays a warning that resembles the following output:

```
PHP Warning:  PHP Startup: Unable to load dynamic library 'mongodb'
```

PIE normally downloads the DLL that matches your PHP runtime. If you see
this warning, confirm that the installed DLL corresponds to the following
PHP runtime properties:

- PHP version (`PHP_VERSION`)
- Thread safety (`PHP_ZTS`)
- Architecture (`PHP_INT_SIZE`)

You can also infer these properties from
[phpinfo()](https://www.php.net/manual/en/function.phpinfo.php). If your
system has multiple PHP runtimes installed, view the `phpinfo()` output
for the correct environment. You can also use the `detect-extension`
script described in the previous section to determine the correct DLL for
your PHP environment.
