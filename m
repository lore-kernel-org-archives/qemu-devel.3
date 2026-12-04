Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87A7606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHiFj9G+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLd2-000245-RD; Fri, 04 Dec 2026 00:14:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd0-00021T-D2
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:38 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLcx-0007Ih-MI
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:38 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f0634667aaso9845995ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361274; x=1796966074; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F+QgwcSlpBjd+Htjb/3FyWGoxjoa5xDg8XUcHwdIQ08=;
 b=fHiFj9G+Px9IKc1I6BvkoqQN0WqdbIrBckpxkfYUOPeowVZBMXYq4r9MdZsaKycCYg
 Xna1B7ri53bDyz+mavev9ZiQgNmS1ehgBWQCNl+QnZRU6qC4TdKrdVgD47o98QHl3BO2
 hbdl8Qt3PY1oYlksiGglSyPvtstd3bwgJaNoI3EHMyygj/J5QDQL3xc24Hy4F9rcb2ug
 IlW86/KWIh1uvTrJh8ZgQK2zVRDtLajym1aPeCOo6tRPACzwW16+sH2RBw9+/a38Sv0B
 FjDETwY4eTE6wT0dypTNEXVivPopAIysSIiCmm23PLgale/lwlkfBnqU3ffiUoo3bDlD
 0XJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361274; x=1796966074;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F+QgwcSlpBjd+Htjb/3FyWGoxjoa5xDg8XUcHwdIQ08=;
 b=vCC/JCllTK7bE96Gs1a/Hty24+0tZlFiv7qnDcaSsGqTPxEr6A7YtOekGU5ZLNsnS1
 HGNgwBKpvtO7HHrXOJ2Ra2fVtV70+d3kz579tuhGNO2VPgXn1KtcBIwW9cZRAKrea4lo
 q8ek63oP8WF55bkDuyd7St0H6XLtQVf9oKJYKI5Hw0e8Rsk+bi+yax7/XELpMkf0Ril0
 mzN19el9l7appp+1CKZCc7R8o5u4V8jFXkb4e5GiSlS3y9GiYEIlQuD6wLeS7SFdx1PW
 j+bDt3B9f1AtWV4aik3TKiwDy0p0teLt2FX5AfFueqLD3Y/Bk375n9fT5uuLbpavBt3H
 AGFA==
X-Gm-Message-State: APuU4Z/obp9+toy7TJL+bluVD2akhD3FcTY1PfWuCLwBvt8tON3nIFS4
 ygcKs/9BcA1XV3VjakBXRcdqngr6d16nrZ+GGsCPd5uW60yVes9ih4zd3Sbblnu1ecM=
X-Gm-Gg: AZFdTZd2Ie8nSrJ626gfO+TtQh9Z8BEpetHGJxZk3k/VCRekjwNgpN+19eWd/AiMavs
 Npk12pDSBnqVwwEW9o48IYpvTYwgE933Glze1GQ7YZBtxrcANdqjPdnR8jrWbpB9PTo/nJmo8Fl
 wY2Eyf/YGrdtAuvHDGSPa1VaY+csNsLyuaRWGLK5ZWBolHoZa7NR3wcAE2c5J+28tXqWEL4ZNYE
 YFBufWt0G/4wrSjSIZdpvh62mFTYAUxDS9x42Kvoj8JOfnhSiCbun7VXHB3Y6dQVj/IIXAv/kDn
 dn8hH7cJ+7CZRcSxC0IRmgp8rsXCkwVUt4JHnTjV0HgNb/gFvBXNwG3+jxdDUUOexLQjPUQGyfg
 5qbDHdIvdMMgNoEQyf8ECHySX/lhvXmtVhfXP1OLNj997RCalXSnUWr5pwkI6KffwTXSsrm0uV/
 Rqqte+YuOeLUBT95pr0N/jpcCni9eRK3mgucLpbdgumaIeeru5tRjiS4sr+s3ppWoNLb+dPAxNf
 Px5m5kmb/ZevqWWhIIowlA6uWVHq3xXMrRe/if5b/qoikJmCZYs52IkPlZDu6zRiP37yNWbyMel
 6R1XMxZjsj0xvtRQoKWNWb7iCgxo0pF9pQDJNwbWLZPo2IgziLwP7BCGpScC12ZIAYSExC00Z6s
 wLAUJn+qy6yqN9TaEyXtSfFL5L6MyUH4=
X-Received: by 2002:a17:90b:3a50:b0:3b3:b562:899c with SMTP id
 98e67ed59e1d1-3b5e0619048mr470749a91.9.1796361274165; 
 Thu, 03 Dec 2026 21:14:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:26 +0000
Subject: [PATCH 02/11] hw/misc/imx31_ccm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-2-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/imx31_ccm.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx31_ccm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx31_ccm.c b/hw/misc/imx31_ccm.c
index 3cb9f44fab..ac0d9f3adf 100644
--- a/hw/misc/imx31_ccm.c
+++ b/hw/misc/imx31_ccm.c
@@ -195,9 +195,9 @@ static uint32_t imx31_ccm_get_clock_frequency(IMXCCMState *dev, IMXClk clock)
     return freq;
 }
 
-static void imx31_ccm_reset(DeviceState *dev)
+static void imx31_ccm_hold_reset(Object *obj, ResetType type)
 {
-    IMX31CCMState *s = IMX31_CCM(dev);
+    IMX31CCMState *s = IMX31_CCM(obj);
 
     memset(s->reg, 0, sizeof(uint32_t) * IMX31_CCM_MAX_REG);
 
@@ -307,9 +307,10 @@ static void imx31_ccm_init(Object *obj)
 static void imx31_ccm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc  = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     IMXCCMClass *ccm = IMX_CCM_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx31_ccm_reset);
+    rc->phases.hold = imx31_ccm_hold_reset;
     dc->vmsd  = &vmstate_imx31_ccm;
     dc->desc  = "i.MX31 Clock Control Module";
 

-- 
2.53.0


