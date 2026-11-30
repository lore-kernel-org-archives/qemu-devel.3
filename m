Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30936606A335
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xoxgoY9J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY53y-00014V-Nt; Mon, 30 Nov 2026 12:21:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY53u-00010P-9Q
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:21:10 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY53s-0003fe-5l
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:21:10 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso6155760a12.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796059267; x=1796664067; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B1KJSlyJ5ZicqtLNrlokNNpPR334S/KeEJuyMgsrOPU=;
 b=xoxgoY9JAHDYRAt/y4AiQTPUv9dKAp4tpDyswNmaODs6xATlsYz6TzlGVVST+jizY8
 C9u+UOo6PXrhGX24n/tXSTfFq9ZhLXzC2zRrG4TZHgHIchn9HITaAowJxkA4uHCc+APh
 kWSRgC2uxzxWDuOPllW7eozUJX24ZP116dl7CzYHZW1dO+t7GoLMeV/v40LpRo7NlJIk
 hVzmbHbpbRrlOJIwiSxc1Lr278jpIisiIhvRHClEjj44rbfBxWiqGa8/CSGGdgwLqUCG
 y6HoPexSvhucnLQULRkhhQXTta6Kfo9CtUhlLSDi2cjzTn/GwXbc+8nNMEjk5RRBielp
 fhIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059267; x=1796664067;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B1KJSlyJ5ZicqtLNrlokNNpPR334S/KeEJuyMgsrOPU=;
 b=Gd9dc4Zs9Ns587lP+bt0RMQjA1Y/Aqtsm9fgP0qbrjzxdV7NTk9rmZGGpXeBz8/jge
 KIEirry68G6uAWZ5zS4HHBsElzBh9leeiSANBpfW6uEI/hEwqB4jFMheCBszxgagha3s
 LngMuMVx+iS7OZyl5t6d1f418g0mHaGYAKBnw0mUp8RrL7VOgeLXgLXIxbXiAQKSJ5D2
 ZmIw+gEi+2eCFejGpljkuF1Otss/6ynSzkTTV27gGGrRVDfDLqah8ayNabgNXUh1lw6u
 QmpLbm+nrAbiq9brORH3tC0iVl8Y2Rbk7+pzsONwkBzTaMU/Yfe1HZBT3UDajL5+43Fi
 5pDA==
X-Gm-Message-State: APuU4Z+eUG3gLJjc1JNXhchokk202aZJt5MUMTQUMlVXVkPbUuehvBgu
 /I6pVkevUy2feqH+ebRSWsPgmR4DaHIUUwiU78ywELUyU3NQ7hDBHTM4RDFTGqtE
X-Gm-Gg: AZFdTZe5Y466P2a7qE0yYBJTQcYPXRfLnnw88SDvu8bp+w+q4fvJPSfYA9rP0NqkkGV
 eyWGJSL2zbUPGfpX1/1aoFES/db6Y0s3jmn4GPiRVDGVhTfVP0+mAiZ+O6xbiiSA0a5UsZYS0vX
 edYicErj/LyVHapoeS6z6aR26AqvuYXa6sfQS6ZdK1BvcKCVnN4te4W4phAfuN0cG74kjYf2T33
 2jsYcinau7eZQO9aPhhBorEo8g217ry8ziAjTW8h5WeshTSa95qIhwg2cgPCNqX+1AJP3l3eQH+
 /OqLoulgGt1KW8bnJ+i40oru1lNM6vsEoBMHQaTSNAvburJRML38I9ZRueShkeLYwBn9O92jKyn
 8iEa72AnKzNHt3EkltS1fR2JvEceuAnP/3aJIYWFUmPyrtf9vZYZ+3eaIFTBt0xmCCMR5gjcnj/
 TIJdiBRFM/86yeUSdSkEHmmONBBHH8zRuBWlggve++2KLdDVAFKnThJ3M3nhw6MsK+YMErCYOMC
 RalYtXc8fv+RwhhZAYbAaxVMmNF3ZWw1tfu6Q7gXDXVd1mWbi6DNxRE9VNyg/SzB4AR9ktuGzDv
 GL6N0pJrsRGBalRyqA9rFwZSp1wCTGhD8jrKz5wy6BaYDoIH2sko4AT5o2scoIzulLpEHlzXtgE
 DpabFGpDrpmADozuvX7pJoSdncjP7nbc=
X-Received: by 2002:a05:6300:492:b0:3eb:a2d9:58f1 with SMTP id
 adf61e73a8af0-401493a61ecmr31788015637.9.1796059266614; 
 Mon, 30 Nov 2026 09:21:06 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde7f91c6f5sm15559594a12.27.2026.11.30.09.21.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:21:06 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:20:55 +0000
Subject: [PATCH 1/4] hw/isa/lpc_ich9: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-isa-resettable-v1-1-7ce9b1065b7d@gmail.com>
References: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
In-Reply-To: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x532.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
ich9_lpc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/isa/lpc_ich9.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/isa/lpc_ich9.c b/hw/isa/lpc_ich9.c
index b55b513..51ea46f 100644
--- a/hw/isa/lpc_ich9.c
+++ b/hw/isa/lpc_ich9.c
@@ -588,9 +588,9 @@ static void ich9_lpc_config_write(PCIDevice *d,
     }
 }
 
-static void ich9_lpc_reset(DeviceState *qdev)
+static void ich9_lpc_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *d = PCI_DEVICE(qdev);
+    PCIDevice *d = PCI_DEVICE(obj);
     ICH9LPCState *lpc = ICH9_LPC_DEVICE(d);
     uint32_t rcba_old = pci_get_long(d->config + ICH9_LPC_RCBA);
     int i;
@@ -878,7 +878,7 @@ static void ich9_lpc_class_init(ObjectClass *klass, const void *data)
     static const uint8_t acpi_disable_cmd = ICH9_APM_ACPI_DISABLE;
 
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
-    device_class_set_legacy_reset(dc, ich9_lpc_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = ich9_lpc_reset_hold;
     k->realize = ich9_lpc_realize;
     dc->vmsd = &vmstate_ich9_lpc;
     device_class_set_props(dc, ich9_lpc_properties);

-- 
2.53.0


