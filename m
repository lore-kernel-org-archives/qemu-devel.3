Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73791606A32F
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suYvOBSX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWX-0004it-VX; Fri, 04 Dec 2026 00:07:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWQ-0004f3-4g
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:50 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWC-0002EW-SF
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:40 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso296774a91.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360855; x=1796965655; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b9WE7rx5TYVzJjGbCnIx7+Rgv/PxrIg6gikMa8kRm8A=;
 b=suYvOBSXR2NIfsq1AM5pU+Z3wa+8gskaV1MTQa68S4cYNXsEhXLSy7wvuYEesm/CWF
 ENE4WHn9C9yfvi9HO59nxF9BOAkrBquY4pLQ+qkugUwIo3pIHTgIWw9Fp4neoRpQuDre
 j5i1yrRI4xnYFhTTw6Cyqjqj0eRnc3R6AQ7UDHiX5LKZeVs3VaqMDaRKA8J4+04etUD0
 Lo+bNUwYjAnYTV+UlyJbo1fYDrKoAQThvOykA9lPRgLCDL+oR2kI2MdUtbfqMvSkEKax
 81w3em/HTHxo5RkoAxN473+ySTY7VKOZrjjfEBSS4bpHpfwov52XkpqKfVk4xib0Bw3L
 INAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360855; x=1796965655;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b9WE7rx5TYVzJjGbCnIx7+Rgv/PxrIg6gikMa8kRm8A=;
 b=MOWQqAFcA7Q+4Vb6pBZRrrkqIY2HhK1LhpYfDU3w6GzTEElaGPqIEsciUinyI8KhSI
 isTLO21VKI4jztsGYC0AxsNUnxe91ktyeUrR9MgDWlb6s8F0mse/NhPj7jBHQhn6OWxK
 a/v9BZZiauvD83u7sAxLDqCzazw0cBxGnyTgr4tVYpQrxfO8b/HMmOHJVivL0w1L/4DL
 5Y4VMhsmBuPqLegiV9Tx7g4izIH2X67CJmZjRACNyzYCdRh0bi3g7Jx0siUTsdJQxkBo
 4Cib+7mAkFFikrIzEBw3aknn70g4JlDhIv4Yh8gm2qQVXQsLvM4mz5bloIJZJVEKcRfJ
 Xg+g==
X-Gm-Message-State: APuU4Z9GhIxNeJk3m96p5pnezHvycT0JkxLNyKA3PWNjMVyiGx0tiyka
 Te4FPGRFVopToVsYb04H+Ci3HnP3CZ3VfziQtq6/rBsyJwLZB21ORZU/+ViXkUj1Lcc=
X-Gm-Gg: AZFdTZcnedWggnAGY3+Ki5LP+bkoYHieb4nXMRzr4mKmXOC6XQXHI5QziENBzl5OPoh
 BizMOvafuITDWZU0vH6KYZAwHM0GF1fD3aDFfrSJoBkTusfqgqWuqwhk+abD2FCGWTJohsTiWcq
 /9zSFtYhYk1ldJzYJh9QNsWqHBm3O9/GABVjEwpA4l2w53cDTu+LMBDP/168CvRP9G3a8ghFhqb
 71wdnyiQNSH77GcuNwexuKibuSVx6A9FLErssCJocLo34vXqUQHKATjxbeQxCKKzJ04yxlE7+av
 IviYLAwijQMAlFwwlEWYk2CFaSY1AoYFPNlbrMW3iEFw0SPGMGemN3ujS8EKgKewbfVrvkGPIwa
 z2SU2BCNYzGyW7NWZgAgUs6ylzI0mIl4QVC4rl0x8+vuym0JB6PGsLRlQUYHgqhjm0+UIRCLASc
 jc4+lrUp4HHzsaMz0SIURBS4PTVbkbmAmdKhGxJN72cTiPgJZDpNhXvDwXvHTDBCOC2mzZsBQTz
 VliQTN8Y33QNLPFzWGdhvtftAy6W1IqfFjWz6AiYnwp/YXaFTJUw/9ItOm2EJ07wlWWAB/NWnjY
 kF8aiPn+XCFTv/CQxKvD+1kL3F+tM2I6xZv6FE/HdueA80lo8fSlg2Nljlrga3Ft3ZMFLFJjJRo
 Xz/K8F6lxoSonI8iE8z7I+YksR5bGJLs=
X-Received: by 2002:a17:90a:d2c8:b0:3ac:4e18:237c with SMTP id
 98e67ed59e1d1-3b5e047cb15mr803272a91.0.1796360855168; 
 Thu, 03 Dec 2026 21:07:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:30 +0000
Subject: [PATCH 05/13] hw/misc/armsse-mhu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-5-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/armsse-mhu.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/armsse-mhu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/armsse-mhu.c b/hw/misc/armsse-mhu.c
index 48c4b59067..859ae8b252 100644
--- a/hw/misc/armsse-mhu.c
+++ b/hw/misc/armsse-mhu.c
@@ -145,9 +145,9 @@ static const MemoryRegionOps armsse_mhu_ops = {
     .valid.max_access_size = 4,
 };
 
-static void armsse_mhu_reset(DeviceState *dev)
+static void armsse_mhu_hold_reset(Object *obj, ResetType type)
 {
-    ARMSSEMHU *s = ARMSSE_MHU(dev);
+    ARMSSEMHU *s = ARMSSE_MHU(obj);
 
     s->cpu0intr = 0;
     s->cpu1intr = 0;
@@ -179,8 +179,9 @@ static void armsse_mhu_init(Object *obj)
 static void armsse_mhu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, armsse_mhu_reset);
+    rc->phases.hold = armsse_mhu_hold_reset;
     dc->vmsd = &armsse_mhu_vmstate;
 }
 

-- 
2.53.0


