Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C855D606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OTLV2n8F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbevg-0000wY-UC; Thu, 10 Dec 2026 09:15:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xbevZ-0000m4-KD
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 09:15:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xbevX-0003rU-Qu
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 09:15:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796912119;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CAXpq8hFTbqKbUW8zxXuxKREZde+KOpqO0Xhe81ObHM=;
 b=OTLV2n8Frrbty89+CJkNNwrr4yw+ACEbeeORznKCfpOYoh7OuFPCo8WVDkO0gcfJ0w3KHq
 TWvDh1sK+YCmT6Mly6eb4Hmpi482Rtr6DriVZJ8vSPPWyoMysznU1YVddNjQC/5nh4m0bG
 nMl0NdF6pDjH1KhE5+BYc/QTbepmb9s=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-78-Dx9ciyrKPaG5L5G9Mt67WQ-1; Thu,
 10 Dec 2026 14:15:15 +0000
X-MC-Unique: Dx9ciyrKPaG5L5G9Mt67WQ-1
X-Mimecast-MFC-AGG-ID: Dx9ciyrKPaG5L5G9Mt67WQ_1796912114
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1AAED19670F0; Thu, 10 Dec 2026 14:15:14 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7C31F3001451; Thu, 10 Dec 2026 14:15:11 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: qemu-devel@nongnu.org,
	Richard Henderson <richard.henderson@linaro.org>
Cc: Tristan Madani <tristan@talencesecurity.com>, qemu-stable@nongnu.org,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PULL 5/7] hw/display/tcx: validate blit source address against VRAM
 size
Date: Thu, 10 Dec 2026 15:14:52 +0100
Message-ID: <20261210141454.310269-6-thuth@redhat.com>
In-Reply-To: <20261210141454.310269-1-thuth@redhat.com>
References: <20261210141454.310269-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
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
---
 hw/display/tcx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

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
2.56.1


