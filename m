Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943CA606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3DeaJFQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMU-0003no-LT; Wed, 02 Dec 2026 19:07:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMN-0003m2-Hf
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:42 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuML-0006ed-E4
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:38 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso5984353b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256456; x=1796861256; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0LyiOujkjBf7yjfeMUHvx95sFq+rLPLiKywE17SFwGo=;
 b=g3DeaJFQgbYj3Ku2rVL5I/U9NooUfzVqO5pMoo0nzvNwZA9oQl6grAsyMNPMvunp5T
 xkJfys7jsZs9WHxAU5+uT0ksIrklnZ4xd8gwSLosR/dxoxxeBnuzaux5puzaqOoqTheH
 JGZFQJv4B6ySfI16aiq8Zk4vAxTR5sW3I+LeYzBmVNjAAjiGNYy6vehDFKsdrWpFQ6ir
 ybWpMzIYeqAhGS16Cr4QIRrW3Ievj8XzWSriui8iztUK6Ek7RSjyLnuLSoaNWMKxelpK
 9aJx/K+CRDSowK1ya56n6wdJPHQEp4uRIKmKM4I8SBnbUnjl5/6JO/A9iXRn3ICGYnbz
 3F5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256456; x=1796861256;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0LyiOujkjBf7yjfeMUHvx95sFq+rLPLiKywE17SFwGo=;
 b=twt6jPc4+RxlXFRFFqQoUSClplABJ+q+jxewoaEmTvtYKxVcDXfYgXqfqet859BAhC
 e2YBeiTFOcT4n3oDVYk7bGVEuI8A5GDHYHyLmmTt3AsyUCSISSGMz/1p5nxO3pQLCjH9
 s9wUZqRHhZMGRuDLfYkGNsimxuMHnl0+zHfSXOPXB4kvEbbrOlIgy8P5H9tGX1Xpp6V3
 IfgvCGkqqc0kaJDbykHmskSPnUtg9xLQz1Co/G9giZmT4gWlnrxHDGfC2tMvkuGg9Pad
 CQDEaZcvLdPnFn62ghbqn9ROOUqIjyREaZedgF8XoUA4WP2GvQGf/BPiG6jML22d2LN2
 WQKA==
X-Gm-Message-State: APuU4Z+4GM+OMn/JYyJZURFshs3TI5cL7t8xRz7I0nSg6H2IpzAgYiN1
 A9rdnOYZN1nkh1pqn5bnhavw4+sr+9ElDOh6AROsR6Q0XgU2c2bEbkxBpDd4qRpi
X-Gm-Gg: AZFdTZdMWvERN9cYnPBSmme1LPmhSLeFpVQb0WUcK4ImHQ202FEXftiHXluupKxrdY3
 nKUzs4r0aLOz3TwI9YgrRzNEZk7nsluWyNw5UcWp3RRs7S8EcrnNjY46F1766E3loXjFR/2Z2hs
 EUyLehkMt6TyfxYzu1wUFGzZ3MZgP1fqTUFKYemmRBtIbjKrUxIYgIjwPwEa5HyxT2r4L+hZTOW
 OZmYqUGIg6YmsKxpZyAACuIhwSi4e6B09q8IRx7U7TnGrk67yHe+izieDCVPHNViVtjLyADzn3+
 9uy7SLg2ElG1wi069btB6B3yDRRjXHKQb560A2qPLjXSJzYp0LJqozAdH/WE3mcBV1YrDx0/EeN
 igIUvnjRsxQAYY7fhe+ehF4dPeaDsvdZtPwfEwUvGT6cPfbafm2nSQcBMzbOYE3EkwUmRydHu3+
 aDD0aSDD6iZx8x48WM6NJrn7mzW4FTCEOD03woeaQSUKqtm654RA/JjAoV58/SZCQNHDwJBQE3i
 W2tv8UiF4KIAUo4di+ZtHKIMhgR5zHkWxdc8LnWUoyELizqJXe7ubE7SKFEqzfxksWl1qwLdrrd
 acJWuJcXP7pfxTS0FUT91y36UXO8JOLLlzapEK/GHSpvK8xSSezFl1Z6Z54s5mWkeubBHTgB/i1
 LLxB0ncadbE0aNuZFd5QDQT/+L8viVt4=
X-Received: by 2002:a05:6a21:3d8b:b0:3e2:7c10:d482 with SMTP id
 adf61e73a8af0-4014b564366mr35561992637.16.1796256455925; 
 Wed, 02 Dec 2026 16:07:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:28 +0000
Subject: [PATCH 17/17] hw/net/xilinx_ethlite: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-17-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x431.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
xilinx_ethlite_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/xilinx_ethlite.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/xilinx_ethlite.c b/hw/net/xilinx_ethlite.c
index 7ea194475f..a248480632 100644
--- a/hw/net/xilinx_ethlite.c
+++ b/hw/net/xilinx_ethlite.c
@@ -297,9 +297,9 @@ static ssize_t eth_rx(NetClientState *nc, const uint8_t *buf, size_t size)
     return size;
 }
 
-static void xilinx_ethlite_reset(DeviceState *dev)
+static void xilinx_ethlite_reset_hold(Object *obj, ResetType type)
 {
-    XlnxXpsEthLite *s = XILINX_ETHLITE(dev);
+    XlnxXpsEthLite *s = XILINX_ETHLITE(obj);
 
     s->port_index = 0;
 }
@@ -394,9 +394,10 @@ static const Property xilinx_ethlite_properties[] = {
 static void xilinx_ethlite_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = xilinx_ethlite_realize;
-    device_class_set_legacy_reset(dc, xilinx_ethlite_reset);
+    rc->phases.hold = xilinx_ethlite_reset_hold;
     device_class_set_props(dc, xilinx_ethlite_properties);
 }
 

-- 
2.53.0


