Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A86B606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHqWB5t0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaifk-00080r-F0; Mon, 07 Dec 2026 19:03:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaifi-00080H-UZ
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 19:03:06 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaifh-0005Ey-Io
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 19:03:06 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1b5d5f3d5b8so369644c88.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 16:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796688184; x=1797292984; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Gzv88kUXAWzYCTyJxWdM724o8cRkQTUylH9YYqiBE60=;
 b=rHqWB5t0T8kgRRz0PYNf/5ser1DxK4M+ZEt8a/NLNRlNlEbhIXrUD7Zhul5r6mA+Q9
 v5jP8JcScoSYX38CA/t3bFzjHEaYx4U2vnonALrVhsbTJTaOcUrQusTGKdeLc0S2NWcy
 vBzOQX8t4IMyrGmsHAQkVl15brjyHtnrDpro4q+5+Qc45UQtzCkYtaJH8qDTX+ddVkgY
 UpNv75zyCIWCGrGDfGXmiOWxZOWLq1FY1SD2cj0XCQG4a2f6TjEUL9PKOryRFSB5suAb
 ZVPW1xas5F1HOh/HbzqPGo4Pfq7TwDKW03+tyYsSZaqd44ExdgJtXyz1ovdax2Uox8PB
 yE9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796688184; x=1797292984;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Gzv88kUXAWzYCTyJxWdM724o8cRkQTUylH9YYqiBE60=;
 b=IHuPRPzb1RtTYOqczP4TRbehRXC4dMQgs9bl6afad1uOnMOvGv4FXR+3CuP2BD4xCn
 ZtBrGZOobCBPdWOG2QmrK/pKkyRXLRMJBKR0CTjCCZPXyZ8V5AOKWp0TKI1tbIwQpfon
 57jBYRqTa4dK1JfGJctUu3HwEAwzQ0IvJpDt2TNYFdvaGhHCyUVFGfKIlT+RHlnv6fw0
 hnVlIceEsfbgEY9Qn8ZSzLK7Z2f/dg0inJX0MjiW0Ba12xS+CL9qZuHMMFYEBmxD/Xwg
 YEyd2SI2GLA4HI6WOw70mu63sdVPLA+Wik4MBS0h1MZqrwAcuaQToZqJxbFmpKGrSpRm
 k3wg==
X-Gm-Message-State: APuU4Z8PQp5lkLxHq6UU8CVmGjaNIgGWrOvN7DubRyk5dfGiC4jnJFzN
 k/RLKjmJmn/gaqj6EBfi58/ommkA2sLUmxB/a6lHxDWeWVI+TROc2Ipcn+MY8OOs
X-Gm-Gg: AZFdTZc7zAIIkfd/82GffkLLnO5nWvjUt/ELcsewBEfb2AjAf2qQXVcw4UkF6yFOUj2
 ETy75LxGoQRw0D7DmBjWIuXhUITkqMXSzAxABMLOUAphxEdjK+7biz27X9h2gBV8nipXLDg6UOE
 JmpoOyQppbVXNbmxeR86IAnOSmkdCoq1bpzxmvAmcZ8wsziJIJxJsXqX4SzvGbkdAIlVFIZscPb
 jnkz3qkgzzNb5TIZLWHjq6y+037O4Gwdchv4MnPgH1km8x2VNbo/jzgyAAZDhVdZekcVTLPvOTE
 TIqLaXd4dxPi+mJeTC5GxrlKjx7IPsmUPZR3VOeEW9hEfwnRdmSu3FfFanRGqLBg5q56m9/Kl0I
 POJldSXMeF73KLIKKxbeIw58ba0jc6XwdnUJnf18NAoSInker6+D9CH56SFWiNoh0o+yE3Kq7PE
 umBqocM58cKSWsmbKnHqU6m+SzEpvbabLIBYXVNDSC3VGxVLANlYGnOYEbQWiUIAyPZje2aek9B
 4pxnZSnkh+u0crPsTajfcIKQFX32FF36Xh3XbqYGXpX05Ftw7ViY1umoJuzHi+w9KpxuaXf/aAm
 Qgeq7Ye9a6qAmW4d8v2LcLJHbPQVAifPe6Jx2ov3qi2GzNmxgvaYJ9pDSsfF
X-Received: by 2002:a05:7022:b150:20b0:143:3c9f:10a6 with SMTP id
 a92af1059eb24-1b5d705e4aamr10474077c88.4.1796688183256; 
 Mon, 07 Dec 2026 16:03:03 -0800 (PST)
Received: from [127.0.1.1] ([200.9.19.104]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6487115sm37244485c88.15.2026.12.07.16.03.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:03:02 -0800 (PST)
From: "Gustavo A." <gustavogyn@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Subject: [PATCH v5 0/3] vfio/pci: Wait for NVIDIA GB202 FSP readiness after
 reset
Date: Mon, 07 Dec 2026 21:02:32 -0300
Message-ID: <179668815252.363858.34927632608875240@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1230;
 envelope-from=gustavogyn@gmail.com; helo=mail-dl1-x1230.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes since v4: I've added Cédric's Reviewed-by: on patches 1-2,
rewrote patch 3's commit message per review, no code changes, and
dropped RFC.

Thanks,
Gustavo

Gustavo A. (3):
  vfio/pci: Convert to Resettable interface
  vfio/pci: Export raw config-space accessors
  vfio/pci: Wait for NVIDIA GB202 FSP readiness after reset

 hw/vfio/pci-quirks.c | 118 +++++++++++++++++++++++++++++++++++++++++++
 hw/vfio/pci.c        |  32 +++++++++---
 hw/vfio/pci.h        |   6 +++
 hw/vfio/trace-events |   1 +
 4 files changed, 150 insertions(+), 7 deletions(-)

-- 
2.56.1


