# utilities

A collection of utilities to aid developers in their day to day interactions with the platform and infrastructure.

__Dependencies__

- [aws cli](https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-install.html)
- [jq](https://stedolan.github.io/jq/download/i) - cli utility for parsing json.

__Style and Standards__

The following naming standards should be used to avoid confusion:

- _dashes_ `-` when naming directories, files, and functions 
- _underscores_ `_` when naming variables

## Assume an AWS Role 

The `assume-role` utility allows you to assume AWS roles and authenticate using MFA. Assuming an AWS role escalates your privileges and enables access to our AWS accounts without having to manage multiple keys or identities.  __All interactions__ with AWS resources require MFA.

### Requirements

- MFA device attached to your AWS account
- AWS credentials (key and secret key)
- [aws cli](https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-install.html) installed and [configured](https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-configure.html#cli-quick-configuration)
- [jq](https://stedolan.github.io/jq/download/), a cli utility for parsing json, installed

### Setup

Clone the repository and add the following to your `~/.bashrc`:

```bash
$ source ~/${PATH_TO_YOUR_GIT_DIRECTORY}/infrastructure/utilities/assume-role
```

and your `~/.bash_aliases`:

```bash
$ alias dev-admin="source ~/${PATH_TO_YOUR_GIT_DIRECTORY}/infrastructure/utilities/assume-role && assume-role dev admin"
```

### How to Assume a Role 

When you issue an `assume-role` command, you will be prompted to supply an MFA token from your MFA device. Create a new terminal session and you'll be able to assume the dev admin role by executing either of the following commands from any directory:

- `assume-role dev admin`
- `dev-admin`

The following help message can be displayed by executing `assume-role help`:

```
Assuming AWS Roles
Usage:   assume-role <account> [dev | prod | qa] <role> [admin | read-only]
Example: assume-role dev admin
```



