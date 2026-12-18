Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3288B606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FdEO+/eR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5cT4B3+2;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FdEO+/eR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5cT4B3+2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeeqX-0003nD-9D; Fri, 18 Dec 2026 15:46:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeeqS-0003mF-UI
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:46:28 -0500
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeeqQ-00035g-By
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:46:28 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 9F50E2257A;
 Fri, 18 Dec 2026 20:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797626784; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=efyFgcPs8yCWPnlk7dasJNtZR2vkp4aOFQ9l8Tw0CDQ=;
 b=FdEO+/eREHSFNhqANF2Y995nkrniZpuh/Q1xpf0byOtEOPLDuP1m2NHEq0U9qNsxeJuog0
 vNR4fGVPx2l4hxdgH/rDznHm0RvCDmMZ0t0CoKOr1iFT5Kj3p0Do0FYvX8xJhOW5N8MVSA
 +NHRwiRXbL0rcFhZ2i9m4E3SRkXUZj0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797626784;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=efyFgcPs8yCWPnlk7dasJNtZR2vkp4aOFQ9l8Tw0CDQ=;
 b=5cT4B3+2D6Mwawc8Y+Mzm2piEedMtnJZuDq9zFkfN7VqgfsJDWLaDTbiOfxtGCecbfIV3e
 Z86fclGokJ5VqLDg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797626784; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=efyFgcPs8yCWPnlk7dasJNtZR2vkp4aOFQ9l8Tw0CDQ=;
 b=FdEO+/eREHSFNhqANF2Y995nkrniZpuh/Q1xpf0byOtEOPLDuP1m2NHEq0U9qNsxeJuog0
 vNR4fGVPx2l4hxdgH/rDznHm0RvCDmMZ0t0CoKOr1iFT5Kj3p0Do0FYvX8xJhOW5N8MVSA
 +NHRwiRXbL0rcFhZ2i9m4E3SRkXUZj0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797626784;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=efyFgcPs8yCWPnlk7dasJNtZR2vkp4aOFQ9l8Tw0CDQ=;
 b=5cT4B3+2D6Mwawc8Y+Mzm2piEedMtnJZuDq9zFkfN7VqgfsJDWLaDTbiOfxtGCecbfIV3e
 Z86fclGokJ5VqLDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5AE2613506;
 Fri, 18 Dec 2026 20:46:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id BqDsNJ2bJWswZgAAD6G6ig:T2
 (envelope-from <farosas@suse.de>); Fri, 18 Dec 2026 20:46:23 +0000
From: Fabiano Rosas <farosas@suse.de>
To: qemu-devel@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PULL 1/3] tests/qtest: Speed up qmp_fd_receive() by doing fewer
 systemcalls
Date: Fri, 18 Dec 2026 17:46:13 -0300
Message-ID: <20261218204615.1113572-2-farosas@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218204615.1113572-1-farosas@suse.de>
References: <20261218204615.1113572-1-farosas@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MIME_TRACE(0.00)[0:+];
 ARC_NA(0.00)[]; TO_DN_SOME(0.00)[]; RCVD_TLS_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; FROM_HAS_DN(0.00)[];
 RCPT_COUNT_THREE(0.00)[3]; FROM_EQ_ENVFROM(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:1;
 envelope-from=farosas@suse.de; helo=smtp-out1.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Huth <thuth@redhat.com>

qmp_fd_receive() currently reads each byte individually via recv()
from the socket. For tests that do a lot of traffic via QMP, this
can be a significant overhead. Unfortunately, we cannot easily use
a buffer for storing characters here, since we don't know the amount
of characters in the current QMP reply yet, and thus we might read
into the next reply already, i.e. the data that is required for the
next call to qmp_fd_receive() instead. A buffer would be required to
be stored on the caller side, and implementing this would be a major
rework in this library and the code using it.

So this patch follows a slightly different approach instead: Read the
bytes into a buffer with MSG_PEEK first - this does not remove the
bytes from the socket queue yet. Then we try to consume as many bytes
from the buffer as possible until a full response has been recognized
or the buffer has been fully consumed. At the end, we then can
finally remove the amount of consumed bytes from the socket queue.

This improvement especially speeds up the device-introspect-test in
thorough mode.

Before the change:

 $ export QTEST_QEMU_BINARY=./qemu-system-aarch64
 $ time tests/qtest/device-introspect-test -m thorough >/dev/null

 real	5m8,861s
 user	2m37,489s
 sys	2m33,150s

With this change included:

 $ export QTEST_QEMU_BINARY=./qemu-system-aarch64
 $ time tests/qtest/device-introspect-test -m thorough >/dev/null

 real	3m21,598s
 user	2m11,187s
 sys	1m11,032s

Signed-off-by: Thomas Huth <thuth@redhat.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
Link: https://lore.kernel.org/qemu-devel/20261126160743.276957-1-thuth@redhat.com
Signed-off-by: Fabiano Rosas <farosas@suse.de>
---
 tests/qtest/libqmp.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/tests/qtest/libqmp.c b/tests/qtest/libqmp.c
index cd12bd26782..9dddeb1eed5 100644
--- a/tests/qtest/libqmp.c
+++ b/tests/qtest/libqmp.c
@@ -68,23 +68,27 @@ QDict *qmp_fd_receive(int fd)
     qmp.response = NULL;
     json_message_parser_init(&qmp.parser, qmp_response, &qmp, NULL);
     while (!qmp.response) {
-        ssize_t len;
-        char c;
+        ssize_t len, consumed;
+        char buf[512];
 
-        len = recv(fd, &c, 1, 0);
-        if (len == -1 && errno == EINTR) {
-            continue;
-        }
-
-        if (len == -1 || len == 0) {
+        /* Get copy of the available data without removing it from the queue */
+        len = RETRY_ON_EINTR(recv(fd, buf, sizeof(buf), MSG_PEEK));
+        if (len <= 0) {
             fprintf(stderr, "Broken pipe\n");
             abort();
         }
 
+        for (consumed = 0; consumed < len && !qmp.response; consumed++) {
+            json_message_parser_feed(&qmp.parser, &buf[consumed], 1);
+        }
+
         if (log) {
-            g_assert(write(2, &c, 1) == 1);
+            g_assert(write(2, buf, consumed) == consumed);
         }
-        json_message_parser_feed(&qmp.parser, &c, 1);
+
+        /* Remove the handled characters from the queue */
+        len = RETRY_ON_EINTR(recv(fd, buf, consumed, 0));
+        g_assert_cmpint(len, ==, consumed);
     }
     if (log) {
         g_assert(write(2, "\n", 1) == 1);
-- 
2.53.0


