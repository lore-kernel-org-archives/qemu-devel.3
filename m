Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F398606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q46Z3Oho
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM52-0007fO-24; Fri, 04 Dec 2026 00:43:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM50-0007e2-6y
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:43:34 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM4x-0001eh-Lq
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:43:33 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso469863a12.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796363010; x=1796967810; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+8pZUiSLbdmQUwyaVOzvl/J08ph77LapGXzD/uWKa2Q=;
 b=Q46Z3OhoCdsmmG+WmXpoVhvG/2TEf+LxjxVCLIr3dR1oyObmkXTrcdqa9K+ph6CM5C
 2ToLOn+U8bq8oXheBjF1rCCWwZ/cTfJMOqica4NNE7tWCxEwh6GIFkqeC4lpvQzPckGM
 29F+CRREwcdfOVXx+3nROOgs3QlxqsIIFGNy8H3wbiH5edKi/v58y4rONF5y5Fpws1sy
 9UgyxRpGb77HbQCk0YZdkVjuRJZsrnamYfEh3qu2mwiHDwdhGVhfDmG662S0/moT+AcN
 hUYPGeEYjrgt9yTY3mriXUDcya3rBgXR2SqrcVQl08cdu9raHq4rQlEvyPtZHzKy4UG1
 pWcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796363010; x=1796967810;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+8pZUiSLbdmQUwyaVOzvl/J08ph77LapGXzD/uWKa2Q=;
 b=dXXlUrMdmsftqpFQavpjiVrIEfvKiO1ym8CdX/tleSmRVKD2yPZFTfnvAutcnmPwdl
 JZ01tP2lrLCNC0ywtz5OGiBlEAA1DCOM/p6iHCTdf7MSacCgZ/Eh5nBEtFX6u6yUeKfx
 /vfpEew5zgTbljwMqWexmOg3My4FonHzHc+7o3MP4ThPSrn6P1WdaRoPV1rdbD9QnF+8
 V/OKSGEWZMX80KcrvTxBgi/3k9jALIr/lXBVxm3x5XhoKDZgq4kYklj2bhNFW2HOTwO7
 SFi7SFHQUaf0NPzu1OlaX2jCQj0H5iUTrmgUFSRRPNhqftQ3cXdWevhSQYgzTwP264PK
 rnzQ==
X-Gm-Message-State: APuU4Z9n0pXqfX4ACwQSHXAH6G66/mTUDwiSTow205bhOhKaYkubahs2
 xXscUojuXSy/dsmbw5sYd4kreyJuRnKdGqJTS5TjMjXC/THIejlv3Pwv
X-Gm-Gg: AZFdTZdlUpZaMlvssnU38TvFLgE1fnA0r7pqqivczRcsSQPpcwcj0D+JFYP+0qpiZPj
 tzd1nQfOMu6cJ16zo5C6uYvwWujf+/gp1NPuHgXge9BZJO26yfAZXihdzcPV/v3IRlctu/SuYMX
 VRD0zsvCGpBMd3bY7awHclkVUXrNOkmz/Cj8g6ptQZK0N7hIUi8W3dVAbyCuF8sqSyY5wgroBm3
 WnJNBlzyITGDzt+sbZwlTkVy0/ri3H+6kkUPFKqdtTHm9Xaw2hWXc4296SNDe1tg28BfUZQ9DJ2
 5xS1IZY+9BB81bowGKO7VUYQwqZtLHm3R88VI1G7p7AkiNz/gdtg76EolKzeKi31//YYGr/wU6b
 9yJPYBMz09QSEAWOCGB61XCQ2uo5lL2jETR9YEYN+/GBJzKSn4QE4gR3wpZGuYXXbNzzY08DSIj
 Wlo2rDC8LzdigR6FSEBN+TveT/wylUNHm9Tk2NBnQeefN+8/WWYgk/mlbbclLt42k/cY9dgroHq
 a/O93brlryfUjpWL+i8CEe4B64iX/J104L1xl5Kmnnz/27faleYu8ka4BiWx1EDfXvs1SOTMpKt
 KKsWHnHAl75ABT8rPfVpKVMc2ow2tPqFdudTI0zogepzj7ntfLXwqOWTlGiUjtt4RW27ZwWGc8x
 SsXx4xSwSbiU9ffOAjzeTJxYzzAsZeSk=
X-Received: by 2002:a05:6a20:a11c:b0:3f9:503d:ee7d with SMTP id
 adf61e73a8af0-4156261c7dcmr1204737637.17.1796363009951; 
 Thu, 03 Dec 2026 21:43:29 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237e1730sm613639a12.23.2026.12.03.21.43.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:43:29 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:43:25 +0000
Subject: [PATCH 2/6] hw/misc/xlnx-zynq-ddrc: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-xilinx-pci-v1-2-570848db8663@gmail.com>
References: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
In-Reply-To: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
To: qemu-devel@nongnu.org
Cc: Francisco Iglesias <francisco.iglesias@amd.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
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

Convert hw/misc/xlnx-zynq-ddrc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/xlnx-zynq-ddrc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/xlnx-zynq-ddrc.c b/hw/misc/xlnx-zynq-ddrc.c
index 9e4f2f37a8..945fc17d92 100644
--- a/hw/misc/xlnx-zynq-ddrc.c
+++ b/hw/misc/xlnx-zynq-ddrc.c
@@ -347,9 +347,9 @@ static const RegisterAccessInfo xlnx_zynq_ddrc_regs_info[] = {
       .reset = 0x00000601 },
 };
 
-static void zynq_ddrctrl_reset(DeviceState *dev)
+static void zynq_ddrctrl_hold_reset(Object *obj, ResetType type)
 {
-    DDRCTRLState *s = DDRCTRL(dev);
+    DDRCTRLState *s = DDRCTRL(obj);
     int i;
 
     for (i = 0; i < ZYNQ_DDRCTRL_NUM_REG; ++i) {
@@ -400,8 +400,9 @@ static void zynq_ddrctrl_init(Object *obj)
 static void zynq_ddrctrl_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, zynq_ddrctrl_reset);
+    rc->phases.hold = zynq_ddrctrl_hold_reset;
     dc->vmsd = &vmstate_zynq_ddrctrl;
 }
 

-- 
2.53.0


