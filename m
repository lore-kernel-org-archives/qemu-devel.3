Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A119B606A32F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 09:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zdxwto7T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZmTQ-0003J1-Uk; Sat, 05 Dec 2026 04:54:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZmTP-0003Ic-Ci
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:54:31 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZmTN-00006k-7A
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:54:30 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb55cda775so10399295e9.0
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 01:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796464467; x=1797069267; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5/Hg5LYn3U7ejzWrGhVEvs3mLQXqrlA+YaPN6/ffMgY=;
 b=zdxwto7Tlnkp7ZOT+DkUhEDVVr8gM7BPve98vE1gC9WdtNXm9lB6TobvVvAuY0jl2v
 9fG91ZfvFtuRCmvax9cnwJ29ibOFgvTWAVnL4oeNlhFjRYUHQxxugdtQDzJWjk8m938N
 5oXu1y539AbFsn/NYNL5Lr9vAha300VJXjOcg6vxzA6avGlPfFPRWV3pZfOZMPIeX2zV
 iT0+9/Jl2/X5XpoIUTlC2O6WNNpRKymv22AMMWDvtDkwH+LBUFax5WMTepDFCUVEfq+L
 fUuk9H7ja9AUSnNoD/HbBMBC8UJXKOnldc5xLD48AEKpQb6mxcB+SeRXHv5Mcpxkr8Sd
 PwdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796464467; x=1797069267;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5/Hg5LYn3U7ejzWrGhVEvs3mLQXqrlA+YaPN6/ffMgY=;
 b=wd/UCEzyzcUg8a2WMmuCJKi7UaYZUbbzngZBEIDy5LCLTYKEFLcJbNl7nOJxAtxayQ
 d77rMq41pujyxaXBh3jX0VijUtAQTBxOz/JYcid4ImYWAU0OR0wFPKB6svJVazVyRqc7
 22Ro/LpaloqgutmMJt1VGFFLxXKbpiXBO+PX4Jd/vyDsuJFsk49r7v1Ix9mXroUGU5DM
 fpyyWcl8kynap+xeUAy0nV6YASSp5qTtD1rPADrQYdBwAnUAYIuUGv9cFoy6/pWN33lD
 9Kbr716HYo2Fd4VLEB5NqZgj+sALQL9LFoDZJ/MEbQL6zM11ilV5oKJDCdgfKmBNs2F9
 wAJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGnjIWGD6R2JSBgLBJbVBMj70yYdwTocmyDFsBoZP68fz+2EpDlZNvcWN9FlkU/vxFEMfKNrlQEtUqL@nongnu.org
X-Gm-Message-State: APuU4Z/2eFZHrSWLYNkFlNY9t69Qfwz8b7TdS6iom/yU0Oe/RExO4ZGy
 i40gTEZtkXXpGPnr41ti1M5j9+kAz/7j14jBICy1LFBQq7QrwF96MWw5vBq+faET078=
X-Gm-Gg: AZFdTZfGh0pHRxjIXei4QOTPrzR9XuW8Xuy9mR9GGyM5o1KFscU9Mvo0wwtgrHqi8BX
 gmGX3I7of2V0kVWlnmVxKCHiq3EywngyXbJRZUFamfmyi0hl7wpQrHPgqnCyd40dCnEuMFeX7lQ
 ZnNX1fLkwjUK8ERCkVAKxA2Ejq+qIilxphbVa7wtbltDtqkDYHy3rZwln86D4VRI9AN6Nm8z83o
 lNSYwowvxRxK8+Sd+y9HrVcl0RhBKbZ86UmXRJpGyNdPV7i9dsalhkIjKrB7B/OTy07oZQxgmy4
 7IF/8NEg4lIu+c2y0KfzD879binE7zy3BASLKM0xj/F9Gg6MW8MFbUH+AAKmsKZSG2NjL3prjyD
 mH/BdK+SWOL7M4PweYQTD2LiLGduS6lD1Dx5k+U5ia8n7uudwAf24ijWs9kuz12p5mPSc/czgzE
 2+8AdVIjFHW5vRtNpxrhkVOTzrU1TGijR2jS0v+BJvbvT0hFLylCONoA9XEIQMGofvN3AUynGoH
 6thco2dWrP2QXzHiK2gnEe7rWN20DoCkzw26cIUpuPPJ32loELvJppmk7a8OEop5g480HR5mBdd
 j+mr1p5WEO2dTq/BVruVXTcipMPSIrmJ/aNOTfBtzB05fOlWiTJQ5PNgi+qMagCpfXDdFXKq3cY
 NdwFML/ZXC0AF4Pqd3PkP83byKot6LujB36PJfqHQMCNXB6tEkJSlGmjZe8y7aLkGL+CdRXJjIV
 GKF19FsqA2RjUamCSc2puxgKxVuDZAABP+3Mc3DyUIr/P48A7YhyWIlvLZqzxaNC9nlWlc
X-Received: by 2002:a7b:cd14:0:b0:4a2:10d:5e0d with SMTP id
 5b1f17b1804b1-4bbe19f3dbamr122560035e9.14.1796464466864; 
 Sat, 05 Dec 2026 01:54:26 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435dbccsm10839395f8f.47.2026.12.05.01.54.26
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Sat, 05 Dec 2026 01:54:26 -0800 (PST)
Date: Sat, 05 Dec 2026 11:53:58 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 Marc-Andr=?UTF-8?B?w6k=?= Lureau <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
Subject: Re: [PATCH 6/6] hw/net/pcnet: Use timer_new_ns_guarded()
User-Agent: meli/0.9.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-7-peter.maydell@linaro.org>
In-Reply-To: <20261204131946.2175006-7-peter.maydell@linaro.org>
Message-ID: <tpkgup.1ftj8jmj3vyiz@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 15:19, Peter Maydell <peter.maydell@linaro.org> wrote:
>The pcnet device performs DMA from a QEMU timer callback.  To avoid
>the possibility of re-entrancy to the device if the guest arranges
>for this DMA to hit the device's own memory-mapped registers, use
>timer_new_ns_guarded() to enable the reentrancy guard while the timer
>callback is executing.
>
>Cc: qemu-stable@nongnu.org
>Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4748
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> hw/net/pcnet.c | 4 +++-
> 1 file changed, 3 insertions(+), 1 deletion(-)
>
>diff --git a/hw/net/pcnet.c b/hw/net/pcnet.c
>index 0bd7d4314e7..cdbd5372d87 100644
>--- a/hw/net/pcnet.c
>+++ b/hw/net/pcnet.c
>@@ -1706,7 +1706,9 @@ void pcnet_common_init(DeviceState *dev, PCNetState *s, NetClientInfo *info)
>     int i;
>     uint16_t checksum;
> 
>-    s->poll_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, pcnet_poll_timer, s);
>+    s->poll_timer = timer_new_ns_guarded(QEMU_CLOCK_VIRTUAL,
>+                                         pcnet_poll_timer, s,
>+                                         &dev->mem_reentrancy_guard);
> 
>     qemu_macaddr_default_if_unset(&s->conf.macaddr);
>     s->nic = qemu_new_nic(info, &s->conf, object_get_typename(OBJECT(dev)),
>-- 
>2.43.0
>

