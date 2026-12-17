Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF6D606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=S+znTmIu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeEqW-0004ph-8L; Thu, 17 Dec 2026 12:01:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE18-0006sJ-SC; Thu, 17 Dec 2026 11:07:51 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE16-00053A-Gi; Thu, 17 Dec 2026 11:07:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522943; bh=tHcb0wq9mL8uuSfn4vIf+OC0CpH91JVn7aomfMUCZ0g=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=S+znTmIuSRFM/cdDLALWLNIbsyhPC5SZXbqv6X6ajUUryaeYIoMnw+CC2s755t732
 A2vwdDyW5f22TqPI2iRZGTSVoNdlnmz95Iz/ZEdoLSd5MwpU0RjbX5eP66DZnYmjJ/
 1cmOO7DoKgBEFObsACzWkzwZZpbg06P1/yGtS1GhZXlN96j5aBpGuJDd7b0gIf+S1G
 IYc6nMcqKMA7fMrB6B3SP6NDWTA5AxpWJ/LzdoZO9cQMZj8Ef7OOd2UgaFYmKUXblA
 MAAFFbOPcUNGevSjCj8okkF36VJqKp35Pf52tasPsLkwIhGYOVUYliTqM1L/XQMZWz
 kM62brcxr29ag==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 3B6A81F0A6F;
 Thu, 17 Dec 2026 18:55:43 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 38E2547BD35;
 Thu, 17 Dec 2026 18:55:43 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 24CDEF0284; Thu, 17 Dec 2026 18:55:43 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Tristan Madani <tristan@talencesecurity.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 47/52] hw/display/artist: fix off-by-one in VRAM read
 bounds check
Date: Thu, 17 Dec 2026 18:55:08 +0300
Message-ID: <20261217155527.2551635-47-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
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
index f24c1d83dd1..a626ab630c3 100644
--- a/hw/display/artist.c
+++ b/hw/display/artist.c
@@ -881,7 +881,7 @@ static uint64_t artist_vram_read(void *opaque, hwaddr addr, unsigned size)
 
     offset = get_vram_offset(s, buf, addr >> 2, 0);
 
-    if (offset > buf->size) {
+    if (offset + sizeof(uint32_t) > buf->size) {
         return 0;
     }
 
-- 
2.47.3


