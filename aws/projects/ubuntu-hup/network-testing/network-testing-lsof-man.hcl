on-authoritative answer simply means the answer is not fetched from the authoritative DNS server for the queried domain name.

First you have to understand how DNS system works. DNS system can be divided into three tiers. They are:

root DNS servers
top-level domain DNS servers
authoritative DNS servers
There's another class of DNS Server usually called local DNS server whose IP address is specified on your operating system.

When your browser connects to a website say example.com,
the browser first queries your local DNS server to get the IP address of example.com.

If the local DNS server doesn't have the A record of example.com,
it will query one of the root DNS servers.

The root DNS server will say:
I don't have the A record but I know the top-level domain DNS server which is responsible for .com domains.

Then your local DNS server query the top-level domain DNS server which is responsible for .com domains.
The TLD DNS server will respond: I don't know either but I know which DNS server is authoritative for example.com.

So your local DNS server queries the authoritative DNS server.
Because the actual DNS record is stored on that authoritative DNS server,
so it will give your local DNS server an answer.
Then this query result is cached on your local DNS server but can be outdated.
When the TTL time has expired,
your local DNS server will update the query result from the authoritative DNS server.
Whenever you query a DNS record on your local DNS server, it returns a non-authoritative (unofficial) answer.
If you want an authoritative answer,
you must explicitly specify the authoritative DNS server when you use nslookup or other utilities.
I think a local DNS server should be called caching DNS server.

When someone registers a domain name,
he/she can specify which DNS server is the authoritative DNS server.
This information is called an NS record.
The NS record will tell a top-level domain DNS server which nameserver holds the domain's A record, MX record, etc.

---------------

The answer you've received is essentially a cached or forwarded response from your local DNS server. Basically, a non-authoritative name server is one that does not contain the records for the zone being queried; your local DNS is likely not going to have Google's name records, for example.

You can get the name servers that are authoritative for a given domain by running host -t ns example.com to retrieve the NS record for example.com.

In the case of Google, we see:

$ host -t ns google.com
google.com name server ns4.google.com.
google.com name server ns1.google.com.
google.com name server ns2.google.com.
google.com name server ns3.google.com.
If you subsequently run your nslookup command against one of those servers, you will get the authoritative answer:

$ nslookup www.google.com ns1.google.com
Server:         ns1.google.com
Address:        216.239.32.10#53

www.google.com  canonical name = www.l.google.com.
Name:   www.l.google.com
Address: 173.194.43.49
Name:   www.l.google.com
Address: 173.194.43.50
Name:   www.l.google.com
Address: 173.194.43.48
Name:   www.l.google.com
Address: 173.194.43.52
Name:   www.l.google.com
Address: 173.194.43.51
If you're using nslookup, to get the NS record type, you can run something like this in interactive mode:

$ nslookup
> set querytype=ns
> google.com
Server:         127.0.0.1
Address:        127.0.0.1#53

Non-authoritative answer:
google.com      nameserver = ns3.google.com.
google.com      nameserver = ns4.google.com.
google.com      nameserver = ns1.google.com.
google.com      nameserver = ns2.google.com.

Authoritative answers can be found from:
ns1.google.com  internet address = 216.239.32.10
So, setting querytype=ns does what the above host command did.
host -t ns lvkbetest.webforms.lvk.dpgmedia.cloud
lvkbetest.webforms.lvk.dpgmedia.cloud is an alias for non-p-nlbpr-p4pgl6b3c6uo-b81977acf2d9ba09.elb.eu-west-1.amazonaws.com.

host -t ns lvkbe.webforms.lvk.dpgmedia.cloud
lvkbe.webforms.lvk.dpgmedia.cloud is an alias for prod-nlbpr-1jc6f3j1ve0qu-a7c2aac0a9e06134.elb.eu-west-1.amazonaws.com.

host [-aCdilrTvVw] [-c class] [-N ndots] [-t type] [-W time] [-R number] [-m flag] hostname [server]
       -a is equivalent to -v -t ANY
       -c specifies query class for non-IN data
       -C compares SOA records on authoritative nameservers
       -d is equivalent to -v
       -i IP6.INT reverse lookups
       -l lists all hosts in a domain, using AXFR
       -m set memory debugging flag (trace|record|usage)
       -N changes the number of dots allowed before root lookup is done
       -r disables recursive processing
       -R specifies number of retries for UDP packets
       -s a SERVFAIL response should stop query
       -t specifies the query type
       -T enables TCP/IP mode
       -v enables verbose output
       -V print version number and exit
       -w specifies to wait forever for a reply
       -W specifies how long to wait for a reply
       -4 use IPv4 query transport only
       -6 use IPv6 query transport only


wolf003@NLC02FX4SNMD6R ~ % lsof -nP -iTCP@lvkbe.webforms.lvk.dpgmedia.cloud
COMMAND   PID    USER   FD   TYPE             DEVICE SIZE/OFF NODE NAME
curl    28583 wolf003    5u  IPv4 0xf06806f502be02df      0t0  TCP 10.5.205.123:62259->10.229.193.134:4443 (CLOSED)
curl    28627 wolf003    5u  IPv4 0xf06806f5024b3d7f      0t0  TCP 10.5.205.123:62272->10.229.193.134:4443 (CLOSED)
curl    28629 wolf003    6u  IPv4 0xf06806f502bb42df      0t0  TCP 10.5.205.123:62313->10.229.194.223:4443 (CLOSED)
curl    29318 wolf003    6u  IPv4 0xf06806f5024b12df      0t0  TCP 10.5.205.123:62401->10.229.193.134:7777 (CLOSED)
curl    29370 wolf003    6u  IPv4 0xf06806f502bb383f      0t0  TCP 10.5.205.123:62464->10.229.194.223:7777 (CLOSED)
wolf003@NLC02FX4SNMD6R ~ % sudo lsof -nP -iTCP@lvkbe.webforms.lvk.dpgmedia.cloud
Password:
COMMAND   PID    USER   FD   TYPE             DEVICE SIZE/OFF NODE NAME
curl    28583 wolf003    5u  IPv4 0xf06806f502be02df      0t0  TCP 10.5.205.123:62259->10.229.193.134:4443 (CLOSED)
curl    28627 wolf003    5u  IPv4 0xf06806f5024b3d7f      0t0  TCP 10.5.205.123:62272->10.229.193.134:4443 (CLOSED)
curl    28629 wolf003    6u  IPv4 0xf06806f502bb42df      0t0  TCP 10.5.205.123:62313->10.229.194.223:4443 (CLOSED)
curl    29318 wolf003    6u  IPv4 0xf06806f5024b12df      0t0  TCP 10.5.205.123:62401->10.229.193.134:7777 (CLOSED)
curl    29370 wolf003    6u  IPv4 0xf06806f502bb383f      0t0  TCP 10.5.205.123:62464->10.229.194.223:7777 (CLOSED)
wolf003@NLC02FX4SNMD6R ~ % sudo lsof -nP -iTCP@lvkbe.webforms.lvk.dpgmedia.cloud -v
lsof version information:
    revision: 4.91
    latest revision: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/
    latest FAQ: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/FAQ
    latest man page: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/lsof_man
    configuration info: libproc-based
    Anyone can list all files.
    /dev warnings are disabled.
    Kernel ID check is disabled.
wolf003@NLC02FX4SNMD6R ~ % sudo lsof -nP -iTCP@lvkbe.webforms.lvk.dpgmedia.cloud -verbose
lsof: illegal option character: e
lsof: unknown -s protocol: "e"
lsof 4.91
 latest revision: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/
 latest FAQ: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/FAQ
 latest man page: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/lsof_man
 usage: [-?abhlnNoOPRtUvVX] [+|-c c] [+|-d s] [+D D] [+|-f[cgG]]
 [-F [f]] [-g [s]] [-i [i]] [+|-L [l]] [+|-M] [-o [o]] [-p s]
 [+|-r [t]] [-s [p:s]] [-S [t]] [-T [t]] [-u s] [+|-w] [-x [fl]] [--] [names]
Use the ``-h'' option to get more help information.
wolf003@NLC02FX4SNMD6R ~ % sudo lsof -nP -iTCP@lvkbe.webforms.lvk.dpgmedia.cloud --verbose
lsof: illegal option character: -
lsof: illegal option character: e
lsof: unknown -s protocol: "e"
lsof 4.91
 latest revision: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/
 latest FAQ: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/FAQ
 latest man page: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/lsof_man
 usage: [-?abhlnNoOPRtUvVX] [+|-c c] [+|-d s] [+D D] [+|-f[cgG]]
 [-F [f]] [-g [s]] [-i [i]] [+|-L [l]] [+|-M] [-o [o]] [-p s]
 [+|-r [t]] [-s [p:s]] [-S [t]] [-T [t]] [-u s] [+|-w] [-x [fl]] [--] [names]
Use the ``-h'' option to get more help information.
wolf003@NLC02FX4SNMD6R ~ % sudo lsof -nP -iTCP@lvkbe.webforms.lvk.dpgmedia.cloud --v
lsof: illegal option character: -
lsof 4.91
 latest revision: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/
 latest FAQ: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/FAQ
 latest man page: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/lsof_man
 usage: [-?abhlnNoOPRtUvVX] [+|-c c] [+|-d s] [+D D] [+|-f[cgG]]
 [-F [f]] [-g [s]] [-i [i]] [+|-L [l]] [+|-M] [-o [o]] [-p s]
 [+|-r [t]] [-s [p:s]] [-S [t]] [-T [t]] [-u s] [+|-w] [-x [fl]] [--] [names]
Use the ``-h'' option to get more help information.
wolf003@NLC02FX4SNMD6R ~ % sudo lsof -nP -iTCP@lvkbe.webforms.lvk.dpgmedia.cloud -V
COMMAND   PID    USER   FD   TYPE             DEVICE SIZE/OFF NODE NAME
curl    28583 wolf003    5u  IPv4 0xf06806f502be02df      0t0  TCP 10.5.205.123:62259->10.229.193.134:4443 (CLOSED)
curl    28627 wolf003    5u  IPv4 0xf06806f5024b3d7f      0t0  TCP 10.5.205.123:62272->10.229.193.134:4443 (CLOSED)
curl    28629 wolf003    6u  IPv4 0xf06806f502bb42df      0t0  TCP 10.5.205.123:62313->10.229.194.223:4443 (CLOSED)
curl    29318 wolf003    6u  IPv4 0xf06806f5024b12df      0t0  TCP 10.5.205.123:62401->10.229.193.134:7777 (CLOSED)
curl    29370 wolf003    6u  IPv4 0xf06806f502bb383f      0t0  TCP 10.5.205.123:62464->10.229.194.223:7777 (CLOSED)
wolf003@NLC02FX4SNMD6R ~ % sudo lsof -nP -iTCP@lvkbe.webforms.lvk.dpgmedia.cloud -Verbose
lsof: illegal option character: e
lsof: unknown -s protocol: "e"
lsof 4.91
 latest revision: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/
 latest FAQ: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/FAQ
 latest man page: ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/lsof_man
 usage: [-?abhlnNoOPRtUvVX] [+|-c c] [+|-d s] [+D D] [+|-f[cgG]]
 [-F [f]] [-g [s]] [-i [i]] [+|-L [l]] [+|-M] [-o [o]] [-p s]
 [+|-r [t]] [-s [p:s]] [-S [t]] [-T [t]] [-u s] [+|-w] [-x [fl]] [--] [names]
Use the ``-h'' option to get more help information.
wolf003@NLC02FX4SNMD6R ~ % man lsof


ENVIRONMENT
       Lsof may access these environment variables.

       LANG          defines a language locale.  See setlocale(3) for the names of other variables that can be used in place of LANG - e.g., LC_ALL,
                     LC_TYPE, etc.

       LSOFDEVCACHE  defines the path to a device cache file.  See the DEVICE CACHE PATH FROM AN ENVIRONMENT VARIABLE section for more information.

       LSOFPERSDCPATH
                     defines the middle component of a modified personal device cache file path.  See the MODIFIED PERSONAL DEVICE CACHE PATH section
                     for more information.

FAQ
       Frequently-asked questions and their answers (an FAQ) are available in the 00FAQ file of the lsof distribution.

       That file is also available via anonymous ftp from lsof.itap.purdue.edu at pub/tools/unix/lsofFAQ.  The URL is:

              ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof/FAQ

FILES
       /dev/kmem     kernel virtual memory device

       /dev/mem      physical memory device

       /dev/swap     system paging device

       .lsof_hostname
                     lsof's device cache file (The suffix, hostname, is the first component of the host's name returned by gethostname(2).)

AUTHORS
       Lsof was written by Victor A.Abell <abe@purdue.edu> of Purdue University.  Many others have contributed to lsof.  They're listed in the
       00CREDITS file of the lsof distribution.

DISTRIBUTION
       The latest distribution of lsof is available via anonymous ftp from the host lsof.itap.purdue.edu.  You'll find the lsof distribution in the
       pub/tools/unix/lsof directory.

       You can also use this URL:

              ftp://lsof.itap.purdue.edu/pub/tools/unix/lsof

       Lsof is also mirrored elsewhere.  When you access lsof.itap.purdue.edu and change to its pub/tools/unix/lsof directory, you'll be given a list
       of some mirror sites.  The pub/tools/unix/lsof directory also contains a more complete list in its mirrors file.  Use mirrors with caution -
       not all mirrors always have the latest lsof revision.

       Some pre-compiled Lsof executables are available on lsof.itap.purdue.edu, but their use is discouraged - it's better that you build your own
       from the sources.  If you feel you must use a pre-compiled executable, please read the cautions that appear in the README files of the
       pub/tools/unix/lsof/binaries subdirectories and in the 00* files of the distribution.

       More information on the lsof distribution can be found in its README.lsof_<version> file.  If you intend to get the lsof distribution and
       build it, please read README.lsof_<version> and the other 00* files of the distribution before sending questions to the author.

SEE ALSO
       Not all the following manual pages may exist in every UNIX dialect to which lsof has been ported.

       access(2), awk(1), crash(1), fattach(3C), ff(1), fstat(8), fuser(1), gethostname(2), isprint(3), kill(1), localtime(3), lstat(2), modload(8),
       mount(8), netstat(1), ofiles(8L), perl(1), ps(1), readlink(2), setlocale(3), stat(2), strftime(3), time(2), uname(1).

                                                                    Revision-4.91                                                             LSOF(8)
(END)
