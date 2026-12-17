Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6862B606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=WUWT+QpG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJag-0005ZF-Th; Thu, 17 Dec 2026 17:04:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEP8-0007ur-4N; Thu, 17 Dec 2026 11:32:41 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEOs-0005KU-5h; Thu, 17 Dec 2026 11:32:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523017; bh=S3d86Hu9rd/BQNmiRFyKgru2r1tl/jMotENlq1/jg84=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=WUWT+QpGTjPg5JyKQjXlR7UgZt4MK1PC01SO+V3Y3nJu6fkJuLjH23YNI5DBTG5gE
 3Xr56MpT+tc2R+8mAWEoZ/m3SUhz5pYxdqmLDWOgbxkp3yYMK9bwdVzpuCxnzF7Wxr
 P9WSBZfnbMe/IYiDLYI/2fJ7BlRok2kdiZzqn9A24iIwSmpFXdy3HRVNvR2RWi/Vna
 CAmqtH6FInWVY47FprMbPQl2t+6zYyP+rVK/7Hg/DokAth8Wy9oX1MOvnb4cjIWukx
 0kCqOOtmqweRzX4eYPdTJ4loQajKqZ8TthIe753jSkPMyTvG0rBAmcHufVeo6f4yTq
 ffrnFqZjVKtaQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id CC25E1F0AE5;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id C5B5147BD76;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id C1D6FF02F4; Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Tristan Madani <tristan@talencesecurity.com>,
 Thomas Huth <thuth@redhat.com>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 50/56] hw/display/sm501: validate framebuffer and
 cursor addresses against VRAM size
Date: Thu, 17 Dec 2026 18:55:44 +0300
Message-ID: <20261217155557.2570656-50-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

The SM501 display controller allows a guest to set the CRT/Panel
framebuffer base address and hardware cursor address to values that
can exceed the actual VRAM allocation via the 0x3FFFFF0 mask.

sm501_update_display() reads width * height * src_bpp bytes from the
framebuffer base without bounds checking. The hardware cursor path
reads 1024 bytes (64x64 at 2bpp) from its base address without
bounds checking. The 2D engine path already validates VRAM bounds
via sm501_rect_outside_vram(), but the display rendering path has
no equivalent check.

Add a full extent check in sm501_update_display() that validates
framebuffer_addr + width * height * src_bpp against the local memory
size using 64-bit arithmetic, and validate the cursor address plus
its fixed 1024-byte pattern size in get_hwc_address().

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4649
Cc: qemu-stable@nongnu.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
Message-ID: <20261029204545.1248782-1-tristmd@gmail.com>
Signed-off-by: Thomas Huth <thuth@redhat.com>
(cherry picked from commit a09e5b8b9df261abd56143d6f93897b635647d92)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/display/sm501.c b/hw/display/sm501.c
index cacb6c87ec9..c1b13a0d0fe 100644
--- a/hw/display/sm501.c
+++ b/hw/display/sm501.c
@@ -630,7 +630,13 @@ static inline int is_hwc_enabled(SM501State *state, int crt)
 static inline uint8_t *get_hwc_address(SM501State *state, int crt)
 {
     uint32_t addr = crt ? state->dc_crt_hwc_addr : state->dc_panel_hwc_addr;
-    return state->local_mem + (addr & 0x03FFFFF0);
+    uint32_t offset = addr & 0x03FFFFF0;
+
+    if (offset + SM501_HWC_WIDTH * SM501_HWC_HEIGHT / 4
+        > get_local_mem_size(state)) {
+        return NULL;
+    }
+    return state->local_mem + offset;
 }
 
 /**
@@ -1815,6 +1821,9 @@ static bool sm501_update_display(void *opaque)
         /* choose cursor draw line function */
         draw_hwc_line = draw_hwc_line_32;
         hwc_src = get_hwc_address(s, crt);
+        if (!hwc_src) {
+            draw_hwc_line = NULL;
+        }
         c_x = get_hwc_x(s, crt);
         c_y = get_hwc_y(s, crt);
         get_hwc_palette(s, crt, hwc_palette);
@@ -1837,6 +1846,9 @@ static bool sm501_update_display(void *opaque)
 
     /* draw each line according to conditions */
     offset = get_fb_addr(s, crt);
+    if (offset + (uint64_t)width * height * src_bpp > get_local_mem_size(s)) {
+        return true;
+    }
     snap = memory_region_snapshot_and_clear_dirty(&s->local_mem_region,
               offset, width * height * src_bpp, DIRTY_MEMORY_VGA);
     for (y = 0; y < height; y++, offset += width * src_bpp) {
-- 
2.47.3


