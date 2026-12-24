# Milestone Close Github Action

Github Action that closes a milestone.

The action runs from a prebuilt image on `ghcr.io` for `linux/amd64` and `linux/arm64`, so it works on both x86 and
ARM runners without building an image at the start of every job.

## Usage

The job needs `issues: write`:

```yaml
- name: Close milestone
  uses: WyriHaximus/github-action-close-milestone@v1
  with:
    number: 42
  env:
    GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
```

## Options

This action supports the following options.

### number

The number of the milestone we want to close.

* *Required*: `Yes`
* *Type*: `integer`
* *Example*: `123`

### failOnError

Fail the step when the GitHub API returns an error, for example for an unknown milestone, repository or a bad token.
By default the step logs a warning and passes.

* *Required*: `No`
* *Type*: `boolean`
* *Default*: `false`
* *Example*: `true`

## License ##

Copyright 2027 [Cees-Jan Kiewiet](http://wyrihaximus.net/)

Permission is hereby granted, free of charge, to any person
obtaining a copy of this software and associated documentation
files (the "Software"), to deal in the Software without
restriction, including without limitation the rights to use,
copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the
Software is furnished to do so, subject to the following
conditions:

The above copyright notice and this permission notice shall be
included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES
OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
OTHER DEALINGS IN THE SOFTWARE.
