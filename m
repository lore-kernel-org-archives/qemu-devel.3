Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873BB606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 00:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mebeqddf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xa0Dx-0001Me-Cy; Sat, 05 Dec 2026 19:35:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <devnull+kevinnguyen4221.gmail.com@kernel.org>)
 id 1xa0Dq-0001MH-BW; Sat, 05 Dec 2026 19:35:23 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <devnull+kevinnguyen4221.gmail.com@kernel.org>)
 id 1xa0Do-0001Yf-IG; Sat, 05 Dec 2026 19:35:22 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DB5D44434C;
 Sun,  6 Dec 2026 00:35:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796517317;
 b=XyS/4s3N50FL94VSLPvF/01oxyUrqN6R/9OV+WroqPZk+IoyG9Ru8K6LHEAqtqMsSveS
 1+EOD0+lzmyWchcapTco078PbwbKjUqg4hcI+1/6F5Dwh7FwjS4e9hh/+pKqlDApfmYOu
 pPFnaPYtyqY7DE5t4YYNnugasKgPgwgf50ZZSOmf97Jq2F/VFu6IkWJaXwQd0p/wZavBL
 k89cgggtWRhW0PJ7JLa5+myHmP+hCYrembIK+Y8fMEexGSBYC0ObeH9vCj3zpAWaksWOA
 m5pEAp0lLISSL1ZAlwii0ZvOzxJ9Eq7UJMoM3NdawevXyQg1SGle/i06bj3w5YJyZWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796517317;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=DRZG3kvJOTKINwLg5Mc76XkGhWMZf4PWPp919Bx7Buc=;
 b=NkmpmY7vcu7YwmY3+NcZqpw6jkDtP2yR7D1dz0lJi68PUOr06t3i4+WovhkKiHS67X/Y
 AY7daFnI859Og57A8nJXPOYCnCmPIIFJHv9Ehjwn4eNeDX9ZCyA7JTaPjaNn/25yxqUjG
 2wt1MAE26sqRZV8ng1kAGJKjYMfd277/aY2VhJ+CMn4C6Oz97t7YPdSAAQoZx8Hq/Mg/8
 vldPh7MRbQKh55Vfuox5R9eP0u+XEC1UCsXImZbEdgVyjDti4ApPYtrkWqp3GrR01ckx/
 wSCVzhYRrDWgNAz9rFc9Tgbh605cK7PFgQjWyfbDoYD8dmLac1ml+e/b1KUF5Q3CTdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 49D561F0093B;
 Sun,  6 Dec 2026 00:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796517317;
 bh=DRZG3kvJOTKINwLg5Mc76XkGhWMZf4PWPp919Bx7Buc=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=mebeqddfcjdFk+Hq+jVJuk5m8QEgkZTH35XGBIL/wd3cJ+CBxi95UpkqOhv6il3ag
 xG9R5L0keolBhTHemweOr4HMktPZLoG5sZgopc2ZjrjXEUDtGHQv1XIQ8l2R/2a70H
 hzpRs1fce1CBUk6nKihsBlW5JWqafuLV+WTq3dDuySY8hLnzXBsPnsCp2PHxzt9UZe
 0km9TpMXVwDTljOGDyDDDKIlRq/EdptkRLp92pKsPxFeZ8u+5HGpyByrJcjcnlbw0D
 5UflRMqTu0uPoHU+L2xFDbrIhaqS9jhUJOh3LwmDAvBzRPiaM9j4i3OaIiWzFCnDlw
 Bbve8+ptk+AhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A054050522;
 Sun,  6 Dec 2026 00:35:16 +0000 (UTC)
From: Kevin Nguyen via B4 Relay <devnull+kevinnguyen4221.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 18:35:10 -0600
Subject: [PATCH v2] libvhost-user: fail SET_LOG_BASE if mmap() of the log fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-libvhost-user-log-mmap-v2-1-fbac761bf1f4@gmail.com>
X-B4-Tracking: v=1; b=H4sIAL2tFGsC/3WNQQ6CMBBFr0K6dgwzIiSuvIdhUUoLYyglLTQaw
 t0tGJcuX/L/e6sI2rMO4patwuvIgd2YgE6ZUL0cOw3cJhaUU4lICAM3sXdhhiU9YXAdWCsnKA0
 V5moUStmIdJ68Nvw6xI/6y2FpnlrNu21f9Bxm599HOeK++0XoXyQiIBRKmbyqLgWV7b2zkoezc
 lbU27Z9AIXlVezOAAAA
X-Change-ID: 20261121-libvhost-user-log-mmap-6f24f5fc1aab
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, vhost-user@lists.linux.dev, 
 qemu-stable@nongnu.org, Kevin Nguyen <kevinnguyen4221@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796517316; l=2235;
 i=kevinnguyen4221@gmail.com; s=20261122; h=from:subject:message-id;
 bh=zJMwjsVXwsptav4RlLlKIZnMW66oGWYu5L+hREpchmM=;
 b=r2GaxXoKRUHVfee5fNqr2cxwnvD4sr3yEKZe/0aqnBW0oO2X2AjhP7r7J8KNJ7yQBbWtT0Ew+
 lawi1vPlV29DPGOGI0tpd3jSIKFYvSWdqkv56O1CWGrNlPRbiIK3Mb1
X-Developer-Key: i=kevinnguyen4221@gmail.com; a=ed25519;
 pk=cBY2wqCM3aigaylJj7NwKyb/YiW+LT6+Ane7Mxc7p0s=
X-Endpoint-Received: by B4 Relay for kevinnguyen4221@gmail.com/20261122
 with auth_id=1599
X-Original-From: Kevin Nguyen <kevinnguyen4221@gmail.com>
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=172.234.252.31;
 envelope-from=devnull+kevinnguyen4221.gmail.com@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_FORGED_REPLYTO=2.095, FREEMAIL_REPLYTO_END_DIGIT=0.25,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: kevinnguyen4221@gmail.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kevin Nguyen <kevinnguyen4221@gmail.com>

If mmap() of the dirty log fd fails, vu_set_log_base_exec() only
prints an error, then unmaps the previous log, stores MAP_FAILED in
dev->log_table and replies as if the request succeeded. The next
request completed with VHOST_F_LOG_ALL set writes through
(uint8_t *)-1 and the backend crashes with SIGSEGV.

Leave the existing log untouched and call vu_panic() instead, without
sending a reply. Setting log_table to NULL would avoid the crash but
silently stop dirty logging, so a migration could complete with
missing pages. The SET_LOG_BASE reply has no status field, so dropping
the connection is the only way to tell the frontend that logging
failed.

Fixes: 7b2e5c65f42f ("contrib: add libvhost-user")
Reported-by: Yuho Choi <oss.patchbox@gmail.com>A
Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4793
Signed-off-by: Kevin Nguyen <kevinnguyen4221@gmail.com>
---
Changes in v2:
- Add Fixes to tag and Cc qemu-stable (Stefano)
- Drop err variable, close fd after the MAP_FAILED check instead
  (Stefano)

To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>
Cc: vhost-user@lists.linux.dev
---
 subprojects/libvhost-user/libvhost-user.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/subprojects/libvhost-user/libvhost-user.c b/subprojects/libvhost-user/libvhost-user.c
index df21581033..8a5ac2ff44 100644
--- a/subprojects/libvhost-user/libvhost-user.c
+++ b/subprojects/libvhost-user/libvhost-user.c
@@ -1174,10 +1174,12 @@ vu_set_log_base_exec(VuDev *dev, VhostUserMsg *vmsg)
 
     rc = mmap(0, log_mmap_size, PROT_READ | PROT_WRITE, MAP_SHARED, fd,
               log_mmap_offset);
-    close(fd);
     if (rc == MAP_FAILED) {
-        perror("log mmap error");
+        vu_panic(dev, "log mmap error: %s", strerror(errno));
+        close(fd);
+        return false;
     }
+    close(fd);
 
     if (dev->log_table) {
         munmap(dev->log_table, dev->log_size);

---
base-commit: 8f66cb79044c370e3813c56ceb7a75a5ca2d0a0e
change-id: 20261121-libvhost-user-log-mmap-6f24f5fc1aab

Best regards,
--  
Kevin Nguyen <kevinnguyen4221@gmail.com>



