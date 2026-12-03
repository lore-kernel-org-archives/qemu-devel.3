Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B691C606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qspi6g+T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzJl-00065T-Hn; Thu, 03 Dec 2026 00:25:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJT-0005y6-BQ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:25:02 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJP-0000Zg-Fp
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:57 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8a07078200fso7383105b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275492; x=1796880292; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2ZKq8JmS4DRrwX/8NkOum8ISxS5zgJZ2VN2gEcJOiB0=;
 b=Qspi6g+TrfVg8+pYD3dF2W/CLysQkx6MdhqZ88UNcxV4VPRJErmZRP83cCGMmTQvXt
 mF7tVOHIG9KO3TAP+zo3KJBx6CnJkVxnWvTI20KOArhH32XDbh7/0fnu6W4VgWO6EG5r
 Eu0o6qv3vfV9uv5Ez2if0EKgWgue81NItX2Kxu2QSL1cDozIjVFwpu2gCxqwWl6e2b0/
 TEfAS2oh/PquHy8HcfMWVq0N0vGsyotTbISMRxtihC+d/RtYpc3gk0YlcwINo5MCr10c
 bSDWdNkkgb5WdTg/AT5ZGzAwYaXGIO/sGblE207B5mbmAkXQ2IdqKAn2EXdIsibylEny
 JnGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275492; x=1796880292;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2ZKq8JmS4DRrwX/8NkOum8ISxS5zgJZ2VN2gEcJOiB0=;
 b=KPG+KROoFQA19Hg1EMN46v+vJomp2c4lbi6GCQRO+8QeIIoxYV/1nAf1m9tJ920Tir
 KHWuDXultpZ2Nxm/3dUaUMF9tlUW9nZ4SwLjUuqj8ngsi2mvUOxz7hw4KD1uGxMfYoY/
 4fzIJsSbWlR++6lCRK3A8RsrG4cCqRcaDO2RazHDRhrexeGIwmn4KAzdfMv+NX94REKF
 m/A5WHrdfC8F65XR6G1ZfF8CCISQNF5cWQleZnc8CuRjYF+lV5kllIx3BcZnvbs4wzyt
 89JIkkfh8gjlfqn8jXjgrG3Mgseo0wqXxS7zUaqY8WN+L+aD3ouo/wtq0ZKU4Cjz5eSK
 j05Q==
X-Gm-Message-State: APuU4Z/T/HC7P0v+pUUxPGXaJ61ZcJksqChJOVTQTuV7nHJB7RVLuTA4
 n9ClbeqGjOh6IzYzdlN14bXt23jok4/gB3G53vy1pgImrGzaPYuvVSdtXdsuZAcd
X-Gm-Gg: AZFdTZfCOdJdCGXdjudupYV3caMw+4eIo8u+iHB5YfVIHd6s5xqo+5Yn9RjqeMC7VV3
 IFIpXB101yriftK8rokOwyYCxK3mfa2eEWcAJm2/doon2Ynna82wraLkacpv6vuvIbK+YH/8u83
 MURsmlpGfYP80mLhMb54uRX3XVAq/unzTg3eivuBjJ1awxDsTGdAPXfCH4aikAss0yw3u041MsW
 l5fHIpL2l4kA2EpNAK+Jpsuw6jO2iD07mzTQZzzTEHszFPDuLkdvkpKNgOa1U8Rdm3z012rrJtP
 g8/InITZvIcFg/G6sawd8a7+qAQPRP41nmhPTo92ZTlb4eiYIabK1PhKy4z8yfxZ+C4I6rWakkc
 ys8qMJabojWEhjghvMfSDUqhoXsTGGOsRTdXvao/ECTqnazoKi1I37tSzaSEnweUL1fZ1912SKw
 6MBs2J5Q0VmCKumeuITHfu4ehVwlj1mysVrCg9UefBLyyFZdlUZ/NX6+d85aQ+nyhEU5Rt4ObJr
 97jn7KP8FZ7ahCSszlM8XuyEd04bkhom3hAjS17tpD4c+zYs460QTPGHT9/Bh6L2FUNZHeFTmB7
 WmQ7pZLtDAeWdlS2GEYk9kVzJDdqtmDhQL5w1IQKnUSLfYfeWw9ZzVe1ppdxLPWaMz2g/YMhkff
 elWyQeOzu5pkX1DAwZXR+rlGB4EmrpI0=
X-Received: by 2002:a05:6a20:a126:b0:3fa:f23f:a1d4 with SMTP id
 adf61e73a8af0-4014db58400mr48336706637.44.1796275492162; 
 Wed, 02 Dec 2026 21:24:52 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm23170992a12.30.2026.12.02.21.24.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:24:51 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:24:46 +0000
Subject: [PATCH 7/7] hw/intc/omap_intc: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-soc-v1-7-3c31f8b48554@gmail.com>
References: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert omap_intc from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/omap_intc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/omap_intc.c b/hw/intc/omap_intc.c
index b2438d2d5f..4c09f85ac8 100644
--- a/hw/intc/omap_intc.c
+++ b/hw/intc/omap_intc.c
@@ -312,9 +312,9 @@ static const MemoryRegionOps omap_inth_mem_ops = {
     },
 };
 
-static void omap_inth_reset(DeviceState *dev)
+static void omap_inth_hold_reset(Object *obj, ResetType type)
 {
-    OMAPIntcState *s = OMAP_INTC(dev);
+    OMAPIntcState *s = OMAP_INTC(obj);
     int i;
 
     for (i = 0; i < s->nbanks; ++i){
@@ -382,8 +382,9 @@ static const Property omap_intc_properties[] = {
 static void omap_intc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, omap_inth_reset);
+    rc->phases.hold = omap_inth_hold_reset;
     device_class_set_props(dc, omap_intc_properties);
     /* Reason: pointer property "clk" */
     dc->user_creatable = false;

-- 
2.53.0


