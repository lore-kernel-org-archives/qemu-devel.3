Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4512606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=hS5xjUSv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJAv-0001Yl-5d; Thu, 17 Dec 2026 16:38:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEJ3-0006NU-EI; Thu, 17 Dec 2026 11:26:28 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEIs-0007aS-TW; Thu, 17 Dec 2026 11:26:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523017; bh=N6fowRCl4MJEpUbE6lPvR/QeUX2BTUSCfJEw2lhM6w8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=hS5xjUSvrrvq3q+Eo+3y0DGzIO3QWk3olexPIrpHutZ39tJqsYphoUkURRL0NBo21
 ftVK3Fzyc1127Ig9ZmRNR4T9nd9k+Qh0nsc6SFNirCzNBVnWs6j04e0z1wtu6+xk+S
 5GhWD08W0j2SsKV2ZTSE31GmU+E22bSMQv418sc0bl4ZAD71A2KIeyDBw2jhLvxO8B
 DGlzAdquSEzT/mAYQj3+uBwm+25JuEF7C6t/37oVS0UsXBjwSrKcpQP6GM325Y35tB
 t/+G/6N0cJouHkytqwcyN1fi8jv/zQIlzH4NmGDj7UPs4z2LlkgYwvUTc53iLd541J
 8beyhmuZ9AXdg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id D86771F0AE9;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id D581047BD78;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id D0403F02F8; Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Tristan Madani <tristan@talencesecurity.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 52/56] hw/display/artist: fix off-by-one in VRAM read
 bounds check
Date: Thu, 17 Dec 2026 18:55:46 +0300
Message-ID: <20261217155557.2570656-52-mjt@tls.msk.ru>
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

artist_vram_read() uses "offset > buf->size" instead of checking
that the full uint32_t read fits within the buffer. This allows a
4-byte read at exactly buf->data + buf->size, entirely past the
heap allocation. All write paths in the same file correctly use
">=" (artist_rop8, block_move, font_write16).

A guest can trigger this via MMIO read addresses that produce
offset == buf->size. The read value is returned to the guest,
leaking 4 bytes of adjacent host heap data.

Fix by checking offset + sizeof(uint32_t) > buf->size.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4652
Cc: qemu-stable@nongnu.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
Message-ID: <20261025173625.3372689-8-tristan@talencesecurity.com>
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Signed-off-by: Thomas Huth <thuth@redhat.com>
(cherry picked from commit 49d5541cb0ebc2e4e3d54e80c7054e91895aaa39)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/display/artist.c b/hw/display/artist.c
index 288d466ec64..5f8cb30660a 100644
--- a/hw/display/artist.c
+++ b/hw/display/artist.c
@@ -882,7 +882,7 @@ static uint64_t artist_vram_read(void *opaque, hwaddr addr, unsigned size)
 
     offset = get_vram_offset(s, buf, addr >> 2, 0);
 
-    if (offset > buf->size) {
+    if (offset + sizeof(uint32_t) > buf->size) {
         return 0;
     }
 
-- 
2.47.3


