Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A093606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=CWWScBgh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeEND-0007Iq-90; Thu, 17 Dec 2026 11:30:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE1d-00006T-RA; Thu, 17 Dec 2026 11:08:19 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE1b-0007N7-Qd; Thu, 17 Dec 2026 11:08:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523012; bh=snKM86hhtFw01PqbCXkY5BUXhF8SubfDHugkdW1utdU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=CWWScBgh5tZd4hhdL/b+HcIqafVQpQfMAl2JfBvAXUV3yvw/DFqm3qI/oLOnk+zBY
 g9eNQityFeYnhwWhClOlumiKseTxksCH/L2zrbJcPjMTC5iYOuurDTJ5bkSC9Z2o0D
 qx/vulGQ5F92Zw/BJzNgZPQYa5kQl6XXhzyIAtddI3JAzLvXN+m22J97VW5pI1fv2n
 jZn6MnJs41ikG2EYqYMSbuMdPeiLesbYuJ+ooyhsD6BPP2EkvQOq0AaBYZ1PrhtQeM
 pOiJaeTKg4fUe+07YayBmyz3AAzQebS52/BHCWGB0oOgyZfSAkZA36lstbmhWGifIG
 yaBisxsv0F8pA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 3B1CA1F0A8D;
 Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 38CA747BD41;
 Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 2A8BBF029C; Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>,
 Anthony Harivel <aharivel@redhat.com>, Peter Xu <peterx@redhat.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 06/56] qemu-vmsr-helper: Actually drop privileges
Date: Thu, 17 Dec 2026 18:55:00 +0300
Message-ID: <20261217155557.2570656-6-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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

From: Cédric Le Goater <clg@redhat.com>

The uid and gid parsed from -u/--user and -g/--group are never used.
clang 23 reports them as -Wunused-but-set-global:

../tools/i386/qemu-vmsr-helper.c:59:12: error: variable 'uid' set but not used [-Werror,-Wunused-but-set-global]
   59 | static int uid = -1;
      |            ^
../tools/i386/qemu-vmsr-helper.c:60:12: error: variable 'gid' set but not used [-Werror,-Wunused-but-set-global]
   60 | static int gid = -1;
      |            ^
2 errors generated.

The warning hides a real bug: drop_privileges() never calls
capng_apply() and never switches to the requested user. Call
capng_change_id() before capng_apply() so CAP_SYS_RAWIO survives the
uid change.

Fixes: 84369d762127 ("tools: build qemu-vmsr-helper")
Cc: Anthony Harivel <aharivel@redhat.com>
Reviewed-by: Peter Xu <peterx@redhat.com>
Link: https://lore.kernel.org/qemu-devel/20261130125615.728947-2-clg@redhat.com
Signed-off-by: Cédric Le Goater <clg@redhat.com>
(cherry picked from commit 556f52f5fb60dba3f2d133f953ef584d6c5a46bf)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/tools/i386/qemu-vmsr-helper.c b/tools/i386/qemu-vmsr-helper.c
index f12fd3c3e81..7b65387f993 100644
--- a/tools/i386/qemu-vmsr-helper.c
+++ b/tools/i386/qemu-vmsr-helper.c
@@ -323,6 +323,16 @@ static int drop_privileges(void)
         return -1;
     }
 
+    if (uid != -1 || gid != -1) {
+        if (capng_change_id(uid, gid, CAPNG_DROP_SUPP_GRP) < 0) {
+            return -1;
+        }
+    }
+
+    if (capng_apply(CAPNG_SELECT_BOTH) != 0) {
+        return -1;
+    }
+
     return 0;
 }
 #endif
-- 
2.47.3


