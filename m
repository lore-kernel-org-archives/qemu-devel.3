Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1AD606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=vc76/KKK;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=ULKCFVpm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:MIME-Version:Date:Subject:in-reply-to:
	references; bh=RnfpHtK1fcoebv7qATwIYoP6VImu77xhLNycxeo5gsw=; b=vc76/KKKOYdsuD
	6boNLgdsP/X1dIlVsivDEYzaUsTbh3F0T8CcK3ZHNCw0ICcw4WzZPQbJkjS2G5s5fBoi/0BxNVQab
	V/Q8JaW8Bixx7SrGiW4w7ElhW1G0ak36WQCIov6Pddde7zcF0icee81YkTkM1lmOCe3w73PZ9Shz9
	UPPT71EN3iHm+K2HjZHB/GcvsPvCdNP+H32bUj5xZdRjE4F9D5i08JeotpmxqG3tcae2ukPetcuVb
	nsTWT01OI22NXQEaoDK1htgebf4XntbRyJCFwUEy3UmpSttODEk1LludtnkSbkRC4VxeMQ7mwOkAS
	cggx01nlznsFiaYpGe1w==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfff3-0002R7-A6; Mon, 21 Dec 2026 10:50:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122115393220fb85643c00020711-8_KaGM@rts-flowmailer.siemens.com>)
 id 1xffeB-00025B-0n
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:50:04 -0500
Received: from mta-64-227.siemens.flowmailer.net ([185.136.64.227])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122115393220fb85643c00020711-8_KaGM@rts-flowmailer.siemens.com>)
 id 1xffe2-0003yW-LM
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:49:55 -0500
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id
 2026122115393220fb85643c00020711 for <qemu-devel@nongnu.org>;
 Mon, 21 Dec 2026 16:39:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=RnfpHtK1fcoebv7qATwIYoP6VImu77xhLNycxeo5gsw=;
 b=ULKCFVpmQlw41spng3v/4Be6dxpqg9q1A0QKveB3mvNIK67uXrDvgN2fY1JAJzvmAH8ebH
 0JK212Y9yIvSTReTEzUSBaYGrC18a513VhaAsCl/c/dZrKp6ExzWQA6LgbUdzyJ2e2e/A7fS
 JHi8WcnfTSNs3I+H4MGIEDQI2CJxgm+mMJ21nMFYqgCar472Supc7bGjZ/T1KHD3BG1boFuX
 1SWFGkBj+K7tAtgHKJpgvFfeXtyfYpRMeIYMUiPT5NZNKlZy/syl9ReonITjvQJVoyibAIjX
 bwk5QYO7slKkNP3q8TduC8A3T6/+r4/NTnGnsM4n1pM38lvDAMI5MSAQ==;
Subject: [PATCH v3 00/16] QMP API for user mode network host forwarding rules
Date: Mon, 21 Dec 2026 16:38:54 +0100
Message-Id: <20261221-adrianf-netdev-user-hostfwd-v3-0-4a1c4364d9ac@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NsQ6CMBDG8VchnT3THhTQyfcwDqW9SgeKabFqC
 O9uYdLFOP6/5H43s0jBUWTHYmaBkotu9DnKXcF0r/yVwJncDDnWAnkFygSnvAVPk6EE93wP/Rg
 n+zAgpTTYIKFqOcvCLZB1z00/X3L3Lk5jeG3PkljX/9wkgEPVVbrsJMcDt6foaCAf93oc2Con/
 NBE81vDrNWlFBJbbRU139qyLG/jFnAgFgEAAA==
X-Change-ID: 20261204-adrianf-netdev-user-hostfwd-555d272e2a80
To: qemu-devel@nongnu.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.64.227;
 envelope-from=fm-1329275-2026122115393220fb85643c00020711-8_KaGM@rts-flowmailer.siemens.com;
 helo=mta-64-227.siemens.flowmailer.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding, removing and listing host forwarding rules of "-netdev user"
at run time currently needs the HMP commands hostfwd_add and
hostfwd_remove, and scraping "info usernet". Ports picked by the host
(port 0) can only be learned from that text output.

This series adds structured QMP commands:
- query-netdev-user-hostfwd
- netdev-user-hostfwd-add
- netdev-user-hostfwd-remove
The host side of a rule is a SocketAddress (inet or unix), the guest
side an InetSocketAddressBase. Users are e.g. the Yocto Project's
testimage and runqemu, which start many QEMU instances in parallel and
need the host ports they got.

Examples, with QEMU started as

  qemu-system-x86_64 ... \
    -netdev user,id=net0,hostfwd=tcp:127.0.0.1:2222-:22 \
    -device virtio-net-pci,netdev=net0 \
    -qmp unix:/tmp/qmp.sock,server=on,wait=off

- List all rules, including the command line ones:
  -> { "execute": "query-netdev-user-hostfwd" }
  <- { "return": [ { "id": "net0", "hostfwd": [
         { "protocol": "tcp",
           "host": { "type": "inet", "host": "127.0.0.1", "port": "2222" },
           "guest": { "host": "10.0.2.15", "port": "22" } } ] } ] }

- Add a rule with a host-picked port; the reply has the port:
  -> { "execute": "netdev-user-hostfwd-add",
       "arguments": { "id": "net0", "hostfwd": {
         "host": { "type": "inet", "host": "127.0.0.1", "port": "0" },
         "guest": { "host": "", "port": "80" } } } }
  <- { "return": { "protocol": "tcp",
         "host": { "type": "inet", "host": "127.0.0.1", "port": "40123" },
         "guest": { "host": "10.0.2.15", "port": "80" } } }

- UDP to an explicit guest address:
  -> { "execute": "netdev-user-hostfwd-add",
       "arguments": { "id": "net0", "hostfwd": { "protocol": "udp",
         "host": { "type": "inet", "host": "", "port": "5353" },
         "guest": { "host": "10.0.2.15", "port": "53" } } } }

- Unix socket to a guest TCP port:
  -> { "execute": "netdev-user-hostfwd-add",
       "arguments": { "id": "net0", "hostfwd": {
         "host": { "type": "unix", "path": "/tmp/guest-ssh.sock" },
         "guest": { "host": "", "port": "22" } } } }

- Remove a rule by its host endpoint, as reported by the query:
  -> { "execute": "netdev-user-hostfwd-remove",
       "arguments": { "id": "net0",
         "host": { "type": "unix", "path": "/tmp/guest-ssh.sock" } } }

Relation to the command line:

The command line is not changed. "-netdev user,hostfwd=..." keeps the
string syntax, also in the JSON form of -netdev, where each rule is
{ "str": "..." } (NetdevUserHostForward). The command line can set up
the same kinds of rules, but only the new QMP commands take them in
structured form, report errors as QMP errors and return the effective
host port. A structured command line option, or deprecating the
string form as discussed on v1, looks like a different optional future
improvement. Today, both forms take the rule as a string:

  -netdev user,id=net0,hostfwd=tcp:127.0.0.1:0-:22,hostfwd=udp::5353-:53

  -netdev '{ "type": "user", "id": "net0",
             "hostfwd": [ { "str": "tcp:127.0.0.1:0-:22" },
                          { "str": "udp::5353-:53" } ] }'

Limitation:

Reporting the port the host picked for port 0 needs
slirp_add_hostxfwd_bound(), which was merged into libslirp with
https://gitlab.freedesktop.org/slirp/libslirp/-/merge_requests/173
targetting version 4.10.
With older libslirp, the rule works, but the query and the add reply
report the port as "0".

Testing:

Built qemu-system-x86_64 against every libslirp release from v4.4.0 to
v4.9.7, and against libslirp with the new slirp_add_hostxfwd_bound()
(version bumped to 4.10.0 locally).

With each of them, ran test_netdev_user_hostfwd, test_info_usernet and
the func-quick suite, plain, under Valgrind and with ASan/UBSan. All
tests pass with all versions.

tcp_output()). This is a libslirp bug, fixed in v4.5.0 by commit
c698e5a0 ("m_cleanup: fix memory leaks").

Note: Valgrind reports a leak only with libslirp v4.4.0 (m_get() from
---
Changes in v3:
- Patch 09 (keep track of active host forwarding rules): the only code
  change. The cleanup loop in slirp_remove_hostfwd_rule() now returns 0
  as soon as it finds the rule. If the rule isn't in the list, it prints
  warn_report("removed host forwarding rule was not tracked").
  This answers Marc-André's comment on v2.
- Base: the series is rebased onto origin/master.
- Link to v2: https://lore.kernel.org/qemu-devel/20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com

Changes in v2:
- Use SocketAddress for the host side and InetSocketAddressBase for
  the guest side
- Accept relative Unix socket paths, made absolute when the rule is
  added or removed
- Doc fixes: "bind to" instead of "listen", intro style, guest port 0,
  relation to NetdevUserHostForward
- Add slirp_find() early and use it in slirp_lookup()
- netdev-user-hostfwd-add returns the installed rule
- Report the effectively bound host address via the new libslirp
  slirp_add_hostxfwd_bound()
- Query: use g_autoptr, check @id first, no error for port 0 on old
  libslirp
- Test: get the libslirp version from meson instead of parsing build
  files
- hostfwd_remove can now remove Unix domain socket rules
- Link to v1: https://lists.nongnu.org/archive/html/qemu-devel/2026-12/msg01313.html

---
Adrian Freihofer (16):
      net/slirp: don't set the error twice when unlinking a Unix socket fails
      net/slirp: report why a host forwarding rule could not be set up
      net/slirp: move slirp_lookup() and hmp_hostfwd_remove() down
      net/slirp: add slirp_find() and use it in slirp_lookup()
      net/slirp: remove a stale Unix socket only once the rule is parsed
      qapi/net: add NetdevUserHostFwd types for user mode host forwarding
      net/slirp: parse host forwarding rules into a NetdevUserHostFwd
      net/slirp: remove host forwarding rules by their host endpoint
      net/slirp: keep track of active host forwarding rules
      net/slirp: accept relative Unix domain socket paths for host forwarding
      net/slirp: record the effective host address of host forwarding rules
      net/slirp: add query-netdev-user-hostfwd QMP command
      net/slirp: add netdev-user-hostfwd-add QMP command
      net/slirp: add netdev-user-hostfwd-remove QMP command
      net/slirp: let hostfwd_remove remove Unix domain socket rules
      tests/functional: test the netdev-user-hostfwd QMP commands

 MAINTAINERS                                        |   1 +
 hmp-commands.hx                                    |   6 +-
 net/slirp.c                                        | 789 ++++++++++++++++-----
 qapi/net.json                                      | 176 ++++-
 tests/functional/generic/meson.build               |   1 +
 .../functional/generic/test_netdev_user_hostfwd.py | 625 ++++++++++++++++
 tests/functional/meson.build                       |   3 +
 7 files changed, 1400 insertions(+), 201 deletions(-)
---
base-commit: efd08ac5564fe63c1ad0a0362dcd3633e6261e0b
change-id: 20261204-adrianf-netdev-user-hostfwd-555d272e2a80

Best regards,
-- 
Adrian Freihofer <adrian.freihofer@siemens.com>


