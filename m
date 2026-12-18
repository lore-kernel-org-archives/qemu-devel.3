Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A630606A331
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vLiwrkPt;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0LbFkHco;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vLiwrkPt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0LbFkHco
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xefI8-0003sp-1J; Fri, 18 Dec 2026 16:15:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xefI6-0003ro-QR
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:15:02 -0500
Received: from smtp-out1.suse.de ([195.135.223.130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xefI4-0005Xm-Pi
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:15:02 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 4EF232255C;
 Fri, 18 Dec 2026 21:14:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797628493; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JP+Knjq5vpfoh2DOGtzPBoZ3OKZD7QUPZ7KYPCsoOJg=;
 b=vLiwrkPtrtTSEMgLhsVwIDEJ7rqHh7RrIC7UacaOYOiKSkB+lHpvXCl7ovzpIzr4oIuXNY
 3OZ4Qg/pve/Otx3oXpoGe0g37BC1y+OwoFRfDzk6L/j2PMdjOwpFwaAKJVh9nGmTIO9cDU
 Qo6PgYN6fbTcvAqVaLODjup3thWQOSo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797628493;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JP+Knjq5vpfoh2DOGtzPBoZ3OKZD7QUPZ7KYPCsoOJg=;
 b=0LbFkHcoQhl6YmmSC9Z9BQaL4cTqDmDKz44414ztjYsvbgvHKY4PxnLF57yxFvsWkJ3/HS
 YeDUev44NeaDTQDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797628493; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JP+Knjq5vpfoh2DOGtzPBoZ3OKZD7QUPZ7KYPCsoOJg=;
 b=vLiwrkPtrtTSEMgLhsVwIDEJ7rqHh7RrIC7UacaOYOiKSkB+lHpvXCl7ovzpIzr4oIuXNY
 3OZ4Qg/pve/Otx3oXpoGe0g37BC1y+OwoFRfDzk6L/j2PMdjOwpFwaAKJVh9nGmTIO9cDU
 Qo6PgYN6fbTcvAqVaLODjup3thWQOSo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797628493;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JP+Knjq5vpfoh2DOGtzPBoZ3OKZD7QUPZ7KYPCsoOJg=;
 b=0LbFkHcoQhl6YmmSC9Z9BQaL4cTqDmDKz44414ztjYsvbgvHKY4PxnLF57yxFvsWkJ3/HS
 YeDUev44NeaDTQDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5E42313506;
 Fri, 18 Dec 2026 21:14:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id nhuGKkiiJWtuAQAAD6G6ig:T2
 (envelope-from <farosas@suse.de>); Fri, 18 Dec 2026 21:14:50 +0000
From: Fabiano Rosas <farosas@suse.de>
To: qemu-devel@nongnu.org
Cc: Peter Xu <peterx@redhat.com>,
	Peter Maydell <peter.maydell@linaro.org>
Subject: [PULL 1/3] docs: migration: Clarify the security posture
Date: Fri, 18 Dec 2026 18:14:40 -0300
Message-ID: <20261218211442.1328157-2-farosas@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218211442.1328157-1-farosas@suse.de>
References: <20261218211442.1328157-1-farosas@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; R_MISSING_CHARSET(0.50)[];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
 FROM_HAS_DN(0.00)[]; ARC_NA(0.00)[]; MIME_TRACE(0.00)[0:+];
 TO_DN_SOME(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 FROM_EQ_ENVFROM(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 RCPT_COUNT_THREE(0.00)[3]; RCVD_TLS_ALL(0.00)[]
Received-SPF: pass client-ip=195.135.223.130; envelope-from=farosas@suse.de;
 helo=smtp-out1.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

We have documented[0] the scenarios in which a migration bug is
considered for a security vulnerability but some ambiguity still
remains, mostly because of the mention of live migration in the
untrusted entities list. Remove that mention and expand the "Security
boundary scope" and "Sensitive configurations" sections with migration
content.

0 - commit 8b6405a493a ("docs: Add security considerations for migration")

Co-authored-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Peter Xu <peterx@redhat.com>
Link: https://lore.kernel.org/qemu-devel/20261124130622.2296899-1-farosas@suse.de
Signed-off-by: Fabiano Rosas <farosas@suse.de>
---
 docs/system/security.rst | 46 +++++++++++++++++++++++++++++++---------
 1 file changed, 36 insertions(+), 10 deletions(-)

diff --git a/docs/system/security.rst b/docs/system/security.rst
index 322ef003536..d01543f14b7 100644
--- a/docs/system/security.rst
+++ b/docs/system/security.rst
@@ -28,7 +28,7 @@ malicious:
 
 - Guest
 - User-facing interfaces (e.g. VNC, SPICE, WebSocket)
-- Network protocols (e.g. NBD, live migration)
+- Network protocols (e.g. NBD)
 - User-supplied files (e.g. disk images, kernels, device trees)
 - Passthrough devices (e.g. PCI, USB)
 
@@ -138,15 +138,21 @@ an issue as a normal bug.
   that affect the level 0 QEMU process. While these bugs should be
   fixed, they will not be triaged as security flaws at this time.
 
-* **migration/snapshots**. Migration failures and snapshot load
-  failures are considered part of normal operation as long as the
-  source virtual machine and savevm file, respectively, are still
-  functional. Aborting the QEMU process at the migration/snapshot
-  destination is similarly not considered a security issue. The
-  migration stream is assumed to be secure as long as the design
-  principles described in the Architecture section are held, in
-  which case plain manipulation of the stream is not considered as
-  an attack vector.
+* **migration/snapshots**. The user must deploy QEMU following the
+  design principles described in the Architecture section to ensure
+  that the migration stream is secure. Plain manipulation of the
+  stream is not considered to be an attack vector. This means that:
+
+  * Migration failures and snapshot load failures are part of normal
+    operation; these are not bugs as long as the source virtual
+    machine or savevm file are still functional.
+  * Aborts, crashes or misbehaviour of the destination QEMU due to an
+    externally manipulated migration stream are bugs, but not security
+    issues.
+  * A crash of the destination QEMU that can be triggered by a guest
+    manipulating a device on the source QEMU before a migration may be
+    a security issue, if it meets the other criteria we document for
+    security issues.
 
 * **uninitialized stack variables**. If the bug scenario relies on
   undefined behaviour from stack variables that lack explicit
@@ -348,3 +354,23 @@ authenticated client to send the bytes that will trigger any QEMU
 misbehavior.  Use of a hardened connection is therefore an
 environmental factor used in determining the risk and severity of a
 network-triggered bug.
+
+Migration (including live updates and snapshots)
+''''''''''''''''''''''''''''''''''''''''''''''''
+
+The act of moving a guest around via the various migration mechanisms
+requires careful consideration of security boundaries being crossed.
+A live migration must only be allowed to occur if measures are in
+place to secure the transport being used against access or
+modification. In some configurations QEMU supports encryption of the
+migration stream. For setups that don't make use of this feature, it's
+the network owner's responsibility to provide proper isolation.
+
+For the non-live modalities such as snapshots, the media used to store
+the migration data (e.g. qcow2 file) must be accessible only to the
+entity in control of the migration infrastructure (e.g. cloud
+administrator or virtual machine management software). The guest owner
+is explicitly excluded in order to safeguard the infrastructure
+provider as well as avoid security policy conflicts. Moreover, end
+users operating QEMU directly should take care to only load a snapshot
+or migration from media originating from a trusted source.
-- 
2.53.0


