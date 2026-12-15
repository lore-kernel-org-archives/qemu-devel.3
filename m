Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172FE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=P1M/afJ/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNN-0006JJ-Js; Tue, 15 Dec 2026 14:39:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNK-0006H7-Qj
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:50 -0500
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNI-0007tE-Ee
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:50 -0500
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-580417d2c44so718444b6e.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363587; x=1797968387; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o1CqOtww6tYnPJZ15cGuIuQCohgEmpA+ApmHv0kOf5E=;
 b=P1M/afJ/vJjkmnyvHtVfp1Tso8AjV/5GGtHbukFoi9iEYAvTfNrrNY4d/Yvd6/fGcn
 M13Op9Vm19lKAL2IY9++ue/W4dmQ+Ofi7OBnzlV4pTVOYyPK/YS877jTrQlcqy/KY0gQ
 TORkLDFzmQkeQXhrIXTnjlrkdN2hD2/siNwHdiHRHzS0Pk6cCdwPK45yAvvDfO3ItaNe
 S60AA0TcHvIlUHjy9wEh+CGB6L4PXAexouusRkhBxaiUTAD1cSHmntgayV8J8CYZCJGj
 QuwEGdwT/koLHXE/19YHcTo3YWy1sbFWIFtLc9I8FQQu+QoZAWKwA7IlHjUgvuo89XjA
 6bjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363587; x=1797968387;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o1CqOtww6tYnPJZ15cGuIuQCohgEmpA+ApmHv0kOf5E=;
 b=ChO1yPTcx0IiM0ZPHRM2pfEbDINY6z/txqNcbKekgziM7SjEPePcsfgjLr2ovW9O5u
 cseJHXzsK6ZpLZBC0JmACE6rKeG8rCfuI5OWJ5cdTgPCK8PQQQmdf9tUF8NoH5WE/w2D
 Oe+kncxMnUoHJ+tv+awETKbvTuAjGb/nhWMSLHsTzxiOa1tYYJgxT88+66s5BBxlINGb
 N5twMVnRBisQ3CL8OX0q1rF8rrH6nfYmGM8T7Nsu2TZrTB7rcLo5R1OUMM59Rx5Wm8OJ
 ZwQi88qbdsTwAWnGds9TVP/VZkf4l55rztsr00Zhb8vNM8MbjmSgGPGWORRd/acstLXb
 wv9A==
X-Gm-Message-State: AB4q+uGXqIhC2iDMTfm6sUfnDWAPjBgJG7B+boHDx4Doby1BFBjEEFm6
 zuzBapXX5wBrZregi0fLQ3AIQ9vXSlh36jcBxlpssFpZ4CRWIUMUc90fsaQINNDrFjw=
X-Gm-Gg: AZFdTZd9+8KOUI2nXlKCCQ8Y3/+DZWoZabwqZqdyb4/sZhYGLT13R8kRwvP9e0ND35S
 pNc6g7jiDJnyCk5Z5HeDkG0kEJKQ7mOVsc0fxwtvCvx/GQP3LkNPBVjNzzNNqlwh4zsCrMGrZMa
 kYQANickkDnNg+nUBt6CFIbQtcKt+XemSeQT2NJmrNGaB6vd2nSjDz2Z2NUmAdWyDGFvK0TCC6q
 PrMnvlhVGhBYPFuRz03i9zAzsO/spZTkL0zbX+VIulR/ZUqtjS9rUSGPaHLAnzQAV3HKJYXcms2
 0XNaL5ULNU4A5r7bqX5hnq2N3Z76s+bUYT1A4QH28SePdC7N6T6TQIR1yuxJmt1wBn+9kgxle3z
 pVZ5QUMquDitB+E+ES2EbLhtfRNadPN2JsD78hn4h3rjR68MQwsa7aUA/jCR/2OKzMhA8CtQE84
 kc1iPt7zMWS1reFZXZreiiVAc8CYpEOq5W9DnzplmFtWlWhrwwpes051EYRGjj2PA5+/jLwvPcm
 QoYFR9eQrX/ObLNb/zDeo90S+sFAZtd44SEO769u/qgCYBZ34A5QlEyEDCJ8qSU9xB1Y7Ujn338
 iEtRoQWYpMMGCautIM7l5543zeF6JE7IMw5eNHRpYo+/+e6JxhrPsMTzTdqQy05UUH8yijwxrDj
 QXeA=
X-Received: by 2002:a05:6808:319a:b0:580:4f2b:c466 with SMTP id
 5614622812f47-581e5864d8emr630717b6e.26.1797363587352; 
 Tue, 15 Dec 2026 11:39:47 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:47 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:37 -0600
Subject: [PATCH 16/17] hw/pci: Clear upper 16 bits of IO base/limit
 register on bridge reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-16-835d3802030d@oss.tenstorrent.com>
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
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

pci_bridge_reset() doesn't clear the upper 16 bits of IO base and limit
registers on reset. On bridges that advertise 32-bit I/O capability, the
previously programmed values remain after reset. Update the function to
clear these values.

Fixes: 6864fa389720 ("sun4u: update PCI topology to include simba PCI bridges")
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci/pci_bridge.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/hw/pci/pci_bridge.c b/hw/pci/pci_bridge.c
index e85932e41a..e6815c4130 100644
--- a/hw/pci/pci_bridge.c
+++ b/hw/pci/pci_bridge.c
@@ -334,6 +334,8 @@ void pci_bridge_reset(DeviceState *qdev)
                                  PCI_PREF_RANGE_MASK & 0xffff);
     pci_set_long(conf + PCI_PREF_BASE_UPPER32, 0);
     pci_set_long(conf + PCI_PREF_LIMIT_UPPER32, 0);
+    pci_set_word(conf + PCI_IO_BASE_UPPER16, 0);
+    pci_set_word(conf + PCI_IO_LIMIT_UPPER16, 0);
 
     pci_set_word(conf + PCI_BRIDGE_CONTROL, 0);
 }

-- 
2.43.0


