Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F16606A333
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CI+ymfwG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6uO/JCY0;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CI+ymfwG;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6uO/JCY0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xefIB-0003vY-AT; Fri, 18 Dec 2026 16:15:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xefI9-0003tF-7o
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:15:05 -0500
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xefI7-0005Y8-Co
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:15:04 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 8DA1E223D5;
 Fri, 18 Dec 2026 21:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797628497; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CeNaXLM7ynlysSzzh7AJNEmzJ7fU/LgTjJ9lE+agbAQ=;
 b=CI+ymfwGzgo0xaoHsjkk64hyQ9l58zbwUKjuhUhnwCgipywlr0tGzlR3mmk2shTSWBCVeG
 mijSnaFfmXrKUGsAyP5knh0l3Dd4JYe0LkcKOIhkFcI+5pIRfJnTyTGvqpuwO6S51FeTzZ
 h0mpenmm4yZBT6Fkw9d4zATkqCclZnc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797628497;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CeNaXLM7ynlysSzzh7AJNEmzJ7fU/LgTjJ9lE+agbAQ=;
 b=6uO/JCY0Vpk2fPFsOZuFPaTKUn2iZtMnoCDsvjFI4UrCPn3TsYfFiSFfg7WD1J1BYksFQS
 EmcgOlTkoLfsbYBw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797628497; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CeNaXLM7ynlysSzzh7AJNEmzJ7fU/LgTjJ9lE+agbAQ=;
 b=CI+ymfwGzgo0xaoHsjkk64hyQ9l58zbwUKjuhUhnwCgipywlr0tGzlR3mmk2shTSWBCVeG
 mijSnaFfmXrKUGsAyP5knh0l3Dd4JYe0LkcKOIhkFcI+5pIRfJnTyTGvqpuwO6S51FeTzZ
 h0mpenmm4yZBT6Fkw9d4zATkqCclZnc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797628497;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CeNaXLM7ynlysSzzh7AJNEmzJ7fU/LgTjJ9lE+agbAQ=;
 b=6uO/JCY0Vpk2fPFsOZuFPaTKUn2iZtMnoCDsvjFI4UrCPn3TsYfFiSFfg7WD1J1BYksFQS
 EmcgOlTkoLfsbYBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 79A0913506;
 Fri, 18 Dec 2026 21:14:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id nhuGKkiiJWtuAQAAD6G6ig:T4
 (envelope-from <farosas@suse.de>); Fri, 18 Dec 2026 21:14:53 +0000
From: Fabiano Rosas <farosas@suse.de>
To: qemu-devel@nongnu.org
Cc: Peter Xu <peterx@redhat.com>, Alexander Mikhalitsyn <alex@amutable.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PULL 3/3] tests/functional/x86_64: fix race in NVMe live migration
 test
Date: Fri, 18 Dec 2026 18:14:42 -0300
Message-ID: <20261218211442.1328157-4-farosas@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218211442.1328157-1-farosas@suse.de>
References: <20261218211442.1328157-1-farosas@suse.de>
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
 RCPT_COUNT_THREE(0.00)[4]; FROM_EQ_ENVFROM(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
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

From: Alexander Mikhalitsyn <alex@amutable.com>

This test uses /tmp to hold test_nvme_mig_workload.pid file, which
is a PID of a "workload" process (producing heavy read I/O).

Earlier I did a mistake and forgot to mount /tmp as tmpfs, instead
/tmp was using the same storage as root-filesystem (which lives on
NVMe device).

The problem here is that for this device we use "snapshot=on" mode,
so after live migration all data that was written on the underlying
disk is lost. It is not critical for the test itself (because it's
read-only test by design), but very critical for the test logic
that uses /tmp to find out the PID of the workload process to kill it
after live migration. Absence of this file causes test to fail
spontaneously.

Another part of the fix to make test more stable is to set migration
parameters downtime-limit and max-bandwith explicitly. As Alex
and Peter has reported only with this change test becomes stable enough.
[ I personally wasn't able to reproduce the problem on my 2 different
amd64 machines. ]

Link: https://lore.kernel.org/all/20260921190345.1709227-1-alex.bennee@linaro.org/
Reported-by: Alex Bennée <alex.bennee@linaro.org>
Tested-by: Peter Xu <peterx@redhat.com>
Tested-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
Link: https://lore.kernel.org/qemu-devel/20261203095327.31399-1-alex@amutable.com
Signed-off-by: Fabiano Rosas <farosas@suse.de>
---
 tests/functional/x86_64/test_nvme_migration.py | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tests/functional/x86_64/test_nvme_migration.py b/tests/functional/x86_64/test_nvme_migration.py
index 890f0aab6d6..a82551309a9 100755
--- a/tests/functional/x86_64/test_nvme_migration.py
+++ b/tests/functional/x86_64/test_nvme_migration.py
@@ -75,6 +75,11 @@ def configure_machine(self, vm):
     def launch_source_vm(self, vm):
         vm.launch()
 
+        vm.cmd('migrate-set-parameters', **{
+            'downtime-limit': 2000000,
+            'max-bandwidth': 10 * 1024**3,
+        })
+
         self.wait_for_console_pattern('Entering emergency mode.', vm)
         prompt = '# '
         self.wait_for_console_pattern(prompt, vm)
@@ -94,6 +99,8 @@ def launch_source_vm(self, vm):
                                           prompt, vm=vm)
         exec_command_and_wait_for_pattern(self, 'mount -t sysfs sysfs /sys',
                                           prompt, vm=vm)
+        exec_command_and_wait_for_pattern(self, 'mount -t tmpfs tmpfs /tmp',
+                                          prompt, vm=vm)
 
         # Run workload before migration to check if it continues
         # to run properly after migration.
-- 
2.53.0


