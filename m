Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253FD606A321
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=MPxRxp1f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNC-000691-Q1; Tue, 15 Dec 2026 14:39:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNB-00067v-8D
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:41 -0500
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYN8-0007ob-7z
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:40 -0500
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-57309bd40b1so741203b6e.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363577; x=1797968377; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZY+WxjsX+gWK+o0nUjlX93Cnv+ZGoYYitxSg175KtGQ=;
 b=MPxRxp1fHEN3kCaHx53FmXPAEeeKXMU39uTrj537+S6V7jt2MTaArgJ3sGj1W6dYop
 59xry3TE1lD5ZlBItyPbLnkX7mq3mpgdeiS0VSannbq1vPf6mKe7cdCjyOamjEM3bncr
 HeXB5KtDyoEqsGaN4RP/mgHCMfMcjJpgsKpiFZN0Di4dqBSoRZ3sdVH/cgst9tsZ9q2J
 flu1UTx3QTF4nXWn7W+o1CQYXvtFjpzJxsfYAAyYCNyoZdpz8ufZf1DmZMWNWBjDoLzL
 7Fl9OkyAXr5ACMidwtZyPMqIxmyH78cIyDJs4xHoBfx7MkQc5eySOdC4aC3QOb/n0SW8
 3LPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363577; x=1797968377;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZY+WxjsX+gWK+o0nUjlX93Cnv+ZGoYYitxSg175KtGQ=;
 b=c0H44MYydxmIX0aimXib5NqsKxx12McYAnR/H4s18AfqPfkk6tNtwXMI7gGtpgpFsm
 MunNzDIgU4WFlue4qrNL7+6TSvYshVxh+C6YRtOVPJ7FCz40C53Ay81KaOAtj7Iu/QtD
 fFPby6m4jC5a0zi+Yw6rG8oQMpyId9vV9DATZU1hRyV8dXQ3q9WN8bxiMrgGJe5a11jB
 PRFBJSO4bpDzBNdMJTPzCsPaWsrc8X5T/NUfoQFMROQkC5d5FkWCOYyTmAQ6WPLCOTV2
 JHm6ogXhwbO1weJZVxYyQDbZa+CIkPnGgfs92JVT/KwhhVbUbw/w6eqwcn2nPzi8A28s
 /f2w==
X-Gm-Message-State: AB4q+uG/qoZTcsO3pjWUglvDXOXn0W0cBLLIUeZNwZcR2YGewGGYu5Df
 cExz8wPUxFI3AuBhirPmqj2CwA46zzLhv3kKOg8OKuZNooHvUWM+odarvWvMcR+47jk=
X-Gm-Gg: AZFdTZfPMxG4BgFfchBxhWWr7odTjXuAnTlk0Z4gi0rz20RiUcciRhVl7BK/+yIXEso
 pZ3FG3QoA3DKwTaiWcd/ZIaMmTchgQe+6ZHaZEWbnz2FCtGD3DjKSmhT5gDXcjMNKQIPD8DfLWK
 6RX2EesTcI/Q161QX4XHHEbULzWMDam6pichqZ0a37pbQac01gTR8LSwZ1FVSmF74rxMx0qRct7
 tLWDoFCD9ZkpEkiyhD7nKVnyF4fqjcbyFBiawr/S9YQ0nEt8d4qmz/GnG8sOyuAo7L6+olTfs+4
 wUDrhmNhxr+hsmLzgIey8ad4xQIaOiUU0ml7Om7epRRxPNmapIWYk9LFUyXagY2u8jSmknvn1jo
 sUaG+7OTyqGc5X996myPR+MLiSk967/IwQdCJ9z37IOs38cRovyWoRZVnKFIhlFO6QnFuyX9Rvf
 Z9brJtguvnRA92/lRPAf2XQB+VXWcIWrWTqh+MC3wwpG1Xdmv/bmlVEEXIgG6KcwYlwVLQCUsw6
 ON3U+RncrumI8BdH67wUcrgQGbgHriLWzOSwFWd3y3R2TmbiatwSEs56ZfFWyZPxPm3BQcPixs+
 3ND9UuWwSmbATbsx16L+y0xuq7vBHbmg7sLo8IiXIMOhGxmXvFRGrNHNLryMP1vAR6umBiQ+KAA
 P938=
X-Received: by 2002:a05:6808:3193:b0:567:f627:67f9 with SMTP id
 5614622812f47-581e54de150mr630618b6e.5.1797363577230; 
 Tue, 15 Dec 2026 11:39:37 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:36 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:23 -0600
Subject: [PATCH 02/17] hw/pci-host/designware: calculate viewport size
 correctly in 64-bit scenarios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-2-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::22a;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x22a.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The size calculation in designware_pcie_update_viewport() can underflow
in cases where the base address is in a 64-bit range. This is because
the base register is 64-bit, and limit register is only 32-bit. The
Designware PCIe datasheet specifies that the upper 32-bits of base must
be added to limit register to compute the end address used in the
calculation. Update the model to do so.

Fixes: d64e5eabc4c7 ("pci: Add support for Designware IP block")
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index b45c109f43..722a3da61c 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -275,7 +275,10 @@ static void designware_pcie_update_viewport(DesignwarePCIERoot *root,
 {
     const uint64_t target = viewport->target;
     const uint64_t base   = viewport->base;
-    const uint64_t size   = (uint64_t)viewport->limit - base + 1;
+    const uint64_t limit_upper = base & ~MAKE_64BIT_MASK(0, 32);
+    const uint64_t limit_lower = viewport->limit;
+    const uint64_t limit  = limit_upper | limit_lower;
+    const uint64_t size   = limit - base + 1;
     const bool enabled    = viewport->cr[1] & DESIGNWARE_PCIE_ATU_ENABLE;
 
     MemoryRegion *current, *other;

-- 
2.43.0


