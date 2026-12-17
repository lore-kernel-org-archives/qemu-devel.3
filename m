Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09EA606A6A9
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=h1pxxBIn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeGOR-0008Ot-Gh; Thu, 17 Dec 2026 13:40:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEIW-0006GG-PV; Thu, 17 Dec 2026 11:25:54 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEIJ-0007Xp-1t; Thu, 17 Dec 2026 11:25:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523017; bh=0S5L4oKnM+/zNHya5b4P2u4+P8T0Ytj/YSdBL7O95Bw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=h1pxxBInFxc/B+FQwATjf2zbCK6f7h4JqLY+70LTSc19o01+GVeyKf7cJceLGIRC2
 7jG6x9o69/YB+loLwNUMqVBlVzCuqgM0qREVPENP2TZPqileRYXUcEFZTWtxF/0JwA
 lgJvd8P0OU1/yTSd7mL5Li9BSEC7UxkgQ361LYFtXTq7aehXFJwQebLduj66LAa48b
 PTPgTYIUkRs+siplgBTnZUwSCbhl/WT7VxkDsJTRdodZDyrw73+N+2ZPgHESghUXKA
 poO8VKP5uwqu09XQzViFfra6gf+3cTLKGCqUFtZpcAYzxwPfyBwpnEtuuq1bO+aVJZ
 Wxjm1VLuhDIxQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id D26F91F0AE7;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id CFF3E47BD77;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id CA01AF02F6; Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Tristan Madani <tristan@talencesecurity.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 51/56] hw/display/tcx: validate blit source address
 against VRAM size
Date: Thu, 17 Dec 2026 18:55:45 +0300
Message-ID: <20261217155557.2570656-51-mjt@tls.msk.ru>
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tristan Madani <tristan@talencesecurity.com>

The TCX blitter's source address (adsr) is extracted from the
guest-written MMIO value as a 24-bit field (max 16 MB) but never
validated against the VRAM allocation size. The standard TCX VRAM
is 1 MB with a total allocation of 9 MB. A guest can trigger a
blit with a source address up to 16 MB, causing memcpy() to read
up to 7 MB past the allocation.

The read data is copied into guest-visible VRAM, enabling host
memory disclosure. Reading unmapped memory causes SIGSEGV.

Both tcx_blit_writel() and tcx_rblit_writel() are affected. Add
validation for both source and destination addresses.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4651
Cc: qemu-stable@nongnu.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
Message-ID: <20261025173625.3372689-7-tristan@talencesecurity.com>
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Signed-off-by: Thomas Huth <thuth@redhat.com>
(cherry picked from commit 4001fd18de2d4f12d03f73a7a7b7c13d850bf9ea)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/display/tcx.c b/hw/display/tcx.c
index 2c33a9c4a32..69a2b0ebdd6 100644
--- a/hw/display/tcx.c
+++ b/hw/display/tcx.c
@@ -575,6 +575,10 @@ static void tcx_blit_writel(void *opaque, hwaddr addr,
         addr = (addr >> 3) & 0xfffff;
         adsr = val & 0xffffff;
         len = ((val >> 24) & 0x1f) + 1;
+        if (addr + len > s->vram_size ||
+            (adsr != 0xffffff && adsr + len > s->vram_size)) {
+            return;
+        }
         if (adsr == 0xffffff) {
             memset(&s->vram[addr], s->tmpblit, len);
             if (s->depth == 24) {
@@ -607,6 +611,10 @@ static void tcx_rblit_writel(void *opaque, hwaddr addr,
         addr = (addr >> 3) & 0xfffff;
         adsr = val & 0xffffff;
         len = ((val >> 24) & 0x1f) + 1;
+        if (addr + len > s->vram_size ||
+            (adsr != 0xffffff && adsr + len > s->vram_size)) {
+            return;
+        }
         if (adsr == 0xffffff) {
             memset(&s->vram[addr], s->tmpblit, len);
             if (s->depth == 24) {
-- 
2.47.3


