Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9686D606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=T96FsRDe;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=Z8CwSFMC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:MIME-Version:Date:Subject:in-reply-to:
	references; bh=13mB2U+++12WzRU6GfDzU4Pwxa9iAR76X6PauToZpRE=; b=T96FsRDeMkjZ7x
	zQh8GGLJqWILTbaGOdeJfgVvyuKYuVEqMyFiMuvpZsM8x8HblwZQGl8XjjjNEpSJdWER2qkBkpZ+G
	3h3hCx6s8H/1QnJtVVeiRbRc+Df/rppOz82GYTiGQ7468ttj5kzQ3g9rmUwFDSP8QQfF9ObZ4vfHz
	Z1rxGjp9621NL8jVofsklSQWyqYXVzYfTT6AwXqsWPDUnYVKCGAfcUt9eJOD8yTKyf8DfzOigO92k
	gDUusTEGR00/T7Mhs39hU9rPInQTXxC1PwJUGs+jJAMNkaOLNrwI4wvCLisXoSTIsfaGytVgkpMTI
	NuzScnuAXkFN3skCA+sQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwo-00050X-D3; Fri, 04 Dec 2026 05:55:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104502beca63f49e00020708-HIRVZc@rts-flowmailer.siemens.com>)
 id 1xZQwk-0004yW-BX
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:22 -0500
Received: from mta-64-226.siemens.flowmailer.net ([185.136.64.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104502beca63f49e00020708-HIRVZc@rts-flowmailer.siemens.com>)
 id 1xZQwh-0005MX-GF
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:21 -0500
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id
 20261204104502beca63f49e00020708 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=13mB2U+++12WzRU6GfDzU4Pwxa9iAR76X6PauToZpRE=;
 b=Z8CwSFMCyi9gE02CwPGcns6jVk+bRhibF2TPGe8RH3gIJbqPN8rjl72LN+01LvM2QJomxE
 f16o84GzrjwyKDiXtkMj2nMkPx202Pu5umsGt0D1GgLBvEsd4FHqOxluX7pxmbffCjblUbgw
 rlKgz7QA4HjBoIAZbws7gEWEtg63DTZz6QKk4THb2Qe2iOEVNGrH4YEeTuizh600+eLxE6s5
 xTFRdSWfUXxaJtpKtV3d3f8I6qVrUFsOhwGxnlSj9DGI3jIQWW4g9MzTXpufP/ELEWDjOavq
 BR6wzh9rZS6P6LAiiW6CWBUPUzrcfLKKqLjvawpsrnL0SzHIkz8FN5aQ==;
Subject: [PATCH 00/16] QMP API for user mode network host forwarding rules
Date: Fri, 04 Dec 2026 11:44:52 +0100
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MPQqAMAxA4atIZgM1WBWvIg7FpJqlSusfiHe3O
 H7Dew8kiSoJ+uKBKKcmXUNGVRYwLS7MgsrZQIaaikyNjqO64DHIznLikXtc1rT7i9Fay9SSkOs
 M5MMWxev934fxfT9iVXMObQAAAA==
X-Change-ID: 20261204-adrianf-netdev-user-hostfwd-555d272e2a80
To: qemu-devel@nongnu.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.64.226;
 envelope-from=fm-1329275-20261204104502beca63f49e00020708-HIRVZc@rts-flowmailer.siemens.com;
 helo=mta-64-226.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, dynamic QEMU user-mode network forwarding requires HMP
(hostfwd_add/hostfwd_remove) and text-scraping "info usernet" to
discover rules or retrieve dynamically assigned host ports (e.g., :0
allocations). This approach lacks stable interfaces and clean QMP error
semantics.
This patch series introduces native, structured QMP commands for adding,
removing, and querying host forwards. This directly benefits
infrastructure like the Yocto Project's testimage and runqemu, where
dynamic port provisioning and validation are critical for robust
automated testing.

Some examples for the user-visible changes:

QEMU started with
  qemu-system-x86_64 ... \
    -netdev user,id=net0,hostfwd=tcp:127.0.0.1:2222-:22 \
    -device virtio-net-pci,netdev=net0 \
    -qmp unix:/tmp/qmp.sock,server=on,wait=off

Raw QMP
- List all rules (includes the command line ones):
  -> { "execute": "query-netdev-user-hostfwd" }
  <- { "return": [ { "id": "net0", "hostfwd": [
         { "host": { "protocol": "tcp", "addr": "127.0.0.1", "port": 2222 },
           "guest-port": 22 } ] } ] }

- Add with host-picked port, then query to learn it:
  -> { "execute": "netdev-user-hostfwd-add",
       "arguments": { "id": "net0",
                      "hostfwd": { "host": { "protocol": "tcp", "addr": "127.0.0.1", "port": 0 },
                                   "guest-port": 80 } } }
  <- { "return": {} }
  -> { "execute": "query-netdev-user-hostfwd", "arguments": { "id": "net0" } }

- UDP with explicit guest address:
  -> { "execute": "netdev-user-hostfwd-add",
       "arguments": { "id": "net0",
                      "hostfwd": { "host": { "protocol": "udp", "port": 5353 },
                                   "guest-addr": "10.0.2.15", "guest-port": 53 } } }

- Unix socket -> guest TCP port:
  -> { "execute": "netdev-user-hostfwd-add",
       "arguments": { "id": "net0",
                      "hostfwd": { "host": { "protocol": "unix", "path": "/tmp/guest-ssh.sock" },
                                   "guest-port": 22 } } }

- Remove (host endpoint must match what the query reports):
  -> { "execute": "netdev-user-hostfwd-remove",
       "arguments": { "id": "net0",
                      "host": { "protocol": "unix", "path": "/tmp/guest-ssh.sock" } } }

Limitation:

libslirp before 4.9 can't report ports assigned with :0. In that case
query-netdev-user-hostfwd fails with "Could not determine the assigned
host port".

Testing:

Testing was done on Linux using a script, which builds QEMU against
several libslirp releases (v4.4.0, v4.5.0, v4.6.1, v4.7.0, v4.8.0 and
v4.9.7) and runs the test_netdev_user_hostfwd.py andtest_info_usernet.py
user-mode networking tests on each one: normal build, with ASan/UBSan,
and under Valgrind.
With libslirp 4.4.0, Valgrind reports a definite leak during the tests
which is in libslirp.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
Adrian Freihofer (16):
      net/slirp: don't set the error twice when unlinking a Unix socket fails
      net/slirp: report why a host forwarding rule could not be set up
      net/slirp: move slirp_lookup() and hmp_hostfwd_remove() down
      net/slirp: remove a stale Unix socket only once the rule is parsed
      qapi/net: add NetdevUserHostFwd types for user mode host forwarding
      net/slirp: parse host forwarding rules into a NetdevUserHostFwd
      net/slirp: remove host forwarding rules by their host endpoint
      net/slirp: keep track of active host forwarding rules
      net/slirp: move the libslirp < 4.9 compatibility defines up
      net/slirp: record the effective host address of host forwarding rules
      net/slirp: add query-netdev-user-hostfwd QMP command
      net/slirp: use slirp_find() in slirp_lookup()
      net/slirp: add netdev-user-hostfwd-add QMP command
      net/slirp: add netdev-user-hostfwd-remove QMP command
      net/slirp: let hostfwd_remove remove Unix domain socket rules
      tests/functional: test the netdev-user-hostfwd QMP commands

 MAINTAINERS                                        |   1 +
 hmp-commands.hx                                    |   6 +-
 net/slirp.c                                        | 737 +++++++++++++++------
 qapi/net.json                                      | 200 ++++++
 tests/functional/generic/meson.build               |   1 +
 .../functional/generic/test_netdev_user_hostfwd.py | 521 +++++++++++++++
 6 files changed, 1259 insertions(+), 207 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-adrianf-netdev-user-hostfwd-555d272e2a80

Best regards,
-- 
Adrian Freihofer <adrian.freihofer@siemens.com>


