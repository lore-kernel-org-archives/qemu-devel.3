Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13947606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1pgdI9p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYEgI-0007rZ-DB; Mon, 30 Nov 2026 22:37:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYDMB-0007pb-6k
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 21:12:35 -0500
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYDM9-0000Th-LY
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 21:12:34 -0500
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-1b59dfe466bso4302305c88.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796091152; x=1796695952; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=volMuIpudDbnFBYfdxss0vIYgHEPSFk1Zv6aERGgM5k=;
 b=j1pgdI9panLBQOb9fiBVJKAoJ0Q6oJzaSVRYFVnumTRJg/FTyaw3IQMMr2Yqsg33A5
 FJI4T7z2n9mLNH981HBcDCRPqJ2jvefWLL9OdnIBGkwbM/Hd/lBr7Lq6c7lD6K6Tr5Lm
 +Z89RD24T2kcXPYwc1dfswHs7DNl/m6gTeTtPswAXhnnDPHuA8ZHc+NUlv8DjxsyUZdY
 iAAt7q+URwPYAxhtq5KtT/KwcVEl6TU661+fcgva+7yKcpjU20NzKTF1NNHUgaL+xS+i
 zLnBf9oHCcujrMmK8h6o558kiIdrFISaz6w3bvhid75wYuaVCTwkOAFaiOLAPY0sDzCx
 /PQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796091152; x=1796695952;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=volMuIpudDbnFBYfdxss0vIYgHEPSFk1Zv6aERGgM5k=;
 b=MinvM3xO3OFDCchwybW0VElG7y8Tky0qbCFW/vAs8dNuAKJx15M+Vvn494Cq2y4SZY
 GjDumUAzMx2H5K16uF5lCoF1kL9HM8SR7c8QTtZ4M/rpsNxPAo0W+9nFoCPMXJqDZlgo
 qMQSl1maCZ3dNvGgJI5Q/ajZeRU9vRf/Ai48zNIJFAeOsj3rPJGzBEvw8l0x5rcL8M5v
 5KmWSZjQi1REU2waAHD4x2b9t+v3hqMsu7clo1a+02dpRp+uqzrZT5K2Vzmy/ZSIOl+F
 MWOsROl8Y6y6pGYq4hPnsHci/JNTifDZDO35aWZQakyzvX3xmDiJbnT1C//PedSSX1xt
 1Hrg==
X-Gm-Message-State: APuU4Z/w6aFXLYnwO7Pzv/RxcMqyUV/zz9tYT/5bvTuU/ChTqm2PEYIs
 vt7ceKbe1GhsaAuLXdVe2r4SyDetG0t+ZkDfvtk0qkEAedJnrdw8R6oOy3KbFZ98GL8=
X-Gm-Gg: AZFdTZc5rSVJoEUHDiNPHF/BUBdMn89wTS3pmbxGMd497xfS/NP1eobcihF0z/ztN4A
 RvdH6bQmqCp84juS9x4y6Es9G56undveHWxKHSO8hxXdQeCts8GDm6DYKpJakzcuXw4yqJmLAYx
 /fhi0WkFBYYQDnehharnljPsUfTvv2mSIm+A8zU4L7K3Djl8tWVGa9yPp6GQPVaTskaTs+MJG08
 s1t3huL1+73e9jUuhMBWqRUPES09igK5Za825tZhRGq9RtVw5Xb7r7nOI2SPQ+/gb54Kyl+c11s
 Z6CEnmzcn01xgj4OU8U4IZu5evUuvPUfcWlcMCHA3RqYtUYHj5ZetgBjlg/M3+JrMcArxVgAQxZ
 7AHfiPlhz3tElFsRDvN+ruungEIodcpUqoR+Lmbhq2uaWI/E3A5E15QscI92fcWgmHIKUi3HkMK
 LDKguI6YhsHOCCpa9oAunn3JbDcEdgGBSKUsJCDgzBzX53FFO25/0ENKSl6/qRGui3b1ahWWcAM
 JyVdkuOdYSaDNloWe7KG9C1AhxenYxfrR77GfyUFx5t9yXkxE1igPNpvOH7PEGA5DYvB0H1DOf4
 nMLvt+OJazqzV8M7jR+raQ3G0LllNxCNKzIH3Z6MhFrKGyBoTBTeet6y5fZs/HWLeBq57cG+7u+
 f+dE=
X-Received: by 2002:a05:7022:7e82:b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1b56f39c64bmr26277593c88.16.1796091151617; 
 Mon, 30 Nov 2026 18:12:31 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5569bffd2sm75980119c88.0.2026.11.30.18.12.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:12:31 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: philmd@oss.qualcomm.com, clg@redhat.com, jamin_lin@aspeedtech.com,
 Daoen Zeng <daoen.zeng@gmail.com>
Subject: [PATCH] hw/usb: Update EHCI IRQ when writing USBINTR
Date: Mon, 30 Nov 2026 21:12:12 -0500
Message-ID: <20261201021212.587513-1-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122c;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dl1-x122c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 30 Nov 2026 22:37:22 -0500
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the IRQ level after writing USBINTR to ensure pending
interrupts are raised when enabled.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5046
Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>
---
 hw/usb/hcd-ehci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/hw/usb/hcd-ehci.c b/hw/usb/hcd-ehci.c
index f371e567f3..cdc3bfce7f 100644
--- a/hw/usb/hcd-ehci.c
+++ b/hw/usb/hcd-ehci.c
@@ -1122,6 +1122,8 @@ static void ehci_opreg_write(void *ptr, hwaddr addr,
 
     case USBINTR:
         val &= USBINTR_MASK;
+        s->usbintr = val;
+        ehci_update_irq(s);
         if (ehci_enabled(s) && (USBSTS_FLR & val)) {
             qemu_bh_schedule(s->async_bh);
         }
-- 
2.47.3


