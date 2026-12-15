Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD79A606A331
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YrSKRblP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXrn-0007qx-R3; Tue, 15 Dec 2026 14:07:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrS-0007lA-KI
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:55 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrL-0003na-G0
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:51 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so739689f8f.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361600; x=1797966400; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nXtYiP3CSfa9NgG5auFqmYnyKsM19m5UZnbTjU/VnLg=;
 b=YrSKRblP+Jj8o3fhobxQTRkM5StRBhHm88RDOg97d2ANqdSga7DIec8CqQwdTPKQQX
 ya7OJuizkiqerD3cT8i/Ho8hCe+PMzxbW0SHe/bj/NyW8KuKSxREOrvvEmDIUyw7QhIK
 fqpaj0L3MywGD/oV3PKYFZtfjJ7iBcf9l7Wbi48PLbu8h4FRfOKmDfPQyCbD0nIlUZQo
 JbBHOa4zOEJl3R6z5KT6mcGAbGK/K7W7+nZj4q8lMJhXm0zIh8C431olZQgELu23EDTQ
 whDX0YprcsOKZ5vvIX9Nv5KlAbDCoa/u6/UKDlUl4jZGzWV3pHi+vvl8QXgf3o4rOups
 bTlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361600; x=1797966400;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nXtYiP3CSfa9NgG5auFqmYnyKsM19m5UZnbTjU/VnLg=;
 b=MJiBUTkWGBjZzWpZMQ7Ys2/+9mfbckg0lPEPLfD6BgBp1hhGgxDY4Z+0Bg4V4ElxPl
 5gv4pRmYCQ9CditCX9otIbosyYwGjYr08EB558qbdwSbe6mdXXvWf3tNtbeVntQ4cJKA
 F3bV802OpxQsg2DmJAlHDAOEN4yD809lPi/UDNKgzOkkqjxFEGBkP+a3gSyJB6tzXI3+
 xsM1hMgoWxyu/n2uhMwfzxCixZ32Ls7SL88gH5NFM/JMoy+cQHeJBdGeXbFJghb4SEw8
 69BdkZocVR8t4/r9hk5SBSn3RTIvWl2DquBPpj11HcA6jmUH9ib+xd+7k0Vnu2kEDxFi
 KKCQ==
X-Gm-Message-State: AB4q+uFFwDfaPnToUieUSsorIj263ex4/1YqyZ5/bzKg1WIp2CJBH6iZ
 jVLOFtiCggLOHdIO4MRl9uBA9/fMofGobH2H6rzDUEhp7KoNllB6PWkZEZkr/ODrhHlS7dWIPyC
 nnpt4Fuc=
X-Gm-Gg: AZFdTZfRV01RzB96pjpcvHCqah5M9MsPUKtcwJpFFLEeTVrupPtDt/I7IdUdHstcSD5
 Ztv080oRjQOmlA3AmdoPTgU2t2SGAMfqOx+RBvClJPaP7oEGFaque7nRiZL4fIm8awsmgUcTUi3
 ENvlkHVmL7pA02i0pSzbZdErJWn57DbEMttKf2QQ2J2JTyvdZ+/cfY5pfPIHOAWWJ2Y9ncIs7Ta
 jYPSXHh0cwhGOKdfHYth950sQIJEjUdueLOuLOTVPJ7BPWfpjJxPtMmCOPEZhNhPVxLlUmw1F0r
 k+HBZf5hHD/w71iH6WEb17xyhh8I7TQimkJcJ87D+6Agq5bBzfLNcD8OMzc9XxkbD/WXqr/9Ntz
 7F2wBFfPIyBTVG3BeRtpnITyB7q0VJFHQs4s/U7klZ/HM5+lo1TSZL4j+RX8xIopeFyIlqDgIbP
 wyvnttdHoC0Ri28maGg+AG3hSzaBuiQlpv0zG4qoGyWNeDngvlvMmb/rrL23fBg9aeaUsmi6CjU
 ckjV2Wu9jVAu8sAwu5dLslJH88Te9H5d0VEluuGc+vqFP3vu6W8+VIYU+nBmj4c+DQTJRsmFg1K
 HlUv9zJ2NVPGRJJJ8r0mXA5WiJ6G2D4T8VMfXbAWdqpTXyC67h5j/kH8CMCBD2ydotszETrjC/H
 akaQeUssoLHZX2NZTzSR2J7XkzhGta9Uod9w+arZYsF8ViYaNSyju1uI=
X-Received: by 2002:a05:6000:2f8a:b0:4cb:7c18:892f with SMTP id
 ffacd0b85a97d-4ea5c7f1ce8mr385750f8f.15.1797361600609; 
 Tue, 15 Dec 2026 11:06:40 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:39 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 09/15] system/memory.c: Convert to engage_reentrancy_guard()
Date: Tue, 15 Dec 2026 19:06:21 +0000
Message-ID: <20261215190627.3850482-10-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Convert the system/memory.c code to use engage_reentrancy_guard()
and restore_reentrancy_guard() instead of open-coding handling
of the engaged_in_io flag. This conversion gives equivalent
behaviour to the old code:
 * if the guard was already engaged then we will return early,
   leaving the guard in its existing state
 * if the guard was not engaged then we will set it across
   the calls to the MR access functions, and clear it on exti

Cc'd to stable because a bugfix will depend on all users of
guards using these functions.

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 system/memory.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/system/memory.c b/system/memory.c
index 56c5dd6c8ab..bbbf43184a7 100644
--- a/system/memory.c
+++ b/system/memory.c
@@ -534,7 +534,8 @@ static MemTxResult access_with_adjusted_size(hwaddr addr,
     unsigned access_size;
     unsigned i;
     MemTxResult r = MEMTX_OK;
-    bool reentrancy_guard_applied = false;
+    MemReentrancyGuard *mem_guard = NULL;
+    bool last_engaged_in_io = false;
 
     if (!access_size_min) {
         access_size_min = 1;
@@ -546,14 +547,15 @@ static MemTxResult access_with_adjusted_size(hwaddr addr,
     /* Do not allow more than one simultaneous access to a device's IO Regions */
     if (mr->dev && !mr->disable_reentrancy_guard &&
         !mr->ram_device && !mr->ram && !mr->rom_device && !mr->readonly) {
-        if (mr->dev->mem_reentrancy_guard.engaged_in_io) {
+        mem_guard = &mr->dev->mem_reentrancy_guard;
+        last_engaged_in_io = engage_reentrancy_guard(mem_guard);
+        if (last_engaged_in_io) {
             warn_report_once("Blocked re-entrant IO on MemoryRegion: "
                              "%s at addr: 0x%" HWADDR_PRIX,
                              memory_region_name(mr), addr);
+            restore_reentrancy_guard(mem_guard, last_engaged_in_io);
             return MEMTX_ACCESS_ERROR;
         }
-        mr->dev->mem_reentrancy_guard.engaged_in_io = true;
-        reentrancy_guard_applied = true;
     }
 
     /* FIXME: support unaligned access? */
@@ -570,8 +572,8 @@ static MemTxResult access_with_adjusted_size(hwaddr addr,
                         access_mask, attrs);
         }
     }
-    if (mr->dev && reentrancy_guard_applied) {
-        mr->dev->mem_reentrancy_guard.engaged_in_io = false;
+    if (mem_guard) {
+        restore_reentrancy_guard(mem_guard, last_engaged_in_io);
     }
     return r;
 }
-- 
2.43.0


