Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4D4606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jERVczAk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5MS-00044P-8g; Mon, 30 Nov 2026 12:40:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Ls-0003Qb-Dh
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:44 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Ln-0005oG-Jv
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:43 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cde5a7d79b0so5468429a12.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796060378; x=1796665178; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5JT8VfxFPyirhnR1FCF+sxkjgLGqrrAeUXhj/R6L374=;
 b=jERVczAkhA0jvKWRq98bc+F7xibO/OYCiKK7g77ucWike/R6yFdfOP3hcxjCAWIj7e
 zVjl5kq4hjI5YPicaQ+x27GA1bardw0McdOF2TYON5qwt4bRxvrjN+9wF4FZsa+1nM+z
 tSNhQ0ebAaScZLtlQppBd4VgOB9Tn3CiRQm4LJSH82ccsbSGC/8V0rIaNfYmfa3G4m0w
 5OQsT20pcazPEY88HfjL/F8bvJuGA2Rgwj+DP+1Uz72lfSZUd0QegFTFxFfZU2lXsjLq
 alXU9xZmxFhUTKyyj/Nlm3i3+dlLGDCWGbC4O4l4EQEApIe71WfK83LRuY9NGAHGR/M+
 S/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060378; x=1796665178;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5JT8VfxFPyirhnR1FCF+sxkjgLGqrrAeUXhj/R6L374=;
 b=woOY1vm38UTcyScqTZmjirko2VkyWQUapyzx6jAt6J1fVfKnOE/IP7jTHU0w6Vw0eT
 ph1ym6k5H1Qsc2PvFIZiOETrjgWxxDxnF6ziji0rqrRfpkTAKLycSYspi0lDcDIbonwI
 Ule/2k3jtwovFGQkwQqEwcAYbkafWn+mjNmNl51y8QJM+42OtcO6TEOhQ8edsMbacC3h
 I2W8r3xGzhJNVWDKbiDMsCoP3oiOFAwbgqWD6Z04hvKeEJFFcJnSFrlz9sajH6uJ0zVG
 mLIW4TDvOXemqXy0MnTup69gsNjqllNlGkJ0mDL7hRc3o6aKxL60W8br89Fh9eGzDxUq
 fZTQ==
X-Gm-Message-State: APuU4Z/J3GDd33AOIdeoZcgXGA3iopOj+tvUiNVm9O/Ph9Je+g/F11Ep
 nyRmgkj439/ha6glBnQVNGhbi4g+N40bAAPqBmMWuG0eMXp+yoIrPjTmO8LWPQ==
X-Gm-Gg: AZFdTZe5Jx+BmpA8dEw8bhLJy/C7Y+UKa5cPDwZykVtpcRv57t2U+RtFJPLCqe9rI/d
 116Z3rBYldFK/eHKwPhmOHmEvmiRvB/YfgU+5lPFa5A9kP2PAWtpU6yzRKjkDf7cskEyqsuB6V/
 C9TiIsSIFqVbgapovMJ3xSSJIkKcXhijG9ggHFVcbZ1Qvw5CFf4TmFwwXBKLV+jo5m4h+pQSZ6f
 WpimlKwGP5aZlOLDt68aY3jLmnqGwWCEjAoVn650ExYOMoy/AYuvkWC1cRUY3BeVOn1OWP/WSAA
 zuFT8cqqibWkl2KZm1BV+ZqJ5VX/+8PNxd0A5j+fw/Hk89dc39VHp/Nrqok0NxjvT8hMddPa/cb
 pBHd95XYlSOhzwVo12GEcmisKRyFv/CwGRdU9fPMws09aO3tx1gv63n3KlmdjFRJqJvXZs7hvH1
 H+vOmf6zoYuHTtIMMNfcc3UB3pWZ2Ugxyy/acv7UgInss9G4BC5ljKP57Ep7ilmECXAJU5Jv7OD
 Q/bpL8RCk/ekNqFswy2ibHen4tHZFuTa8NHCbxUcwzQVJdTZAIagKWMH5srhtbMVUjIQU9NrYQm
 CxshwrJmaxAVQ3GiARRRkGMi2BN+QzCK60QNTYIl6ufPi1943w9AYBWe7KXOOrAETtFx/Lz2BUi
 5weSmWk6oXLEcUDA+8V4lsUzVRDd+umg=
X-Received: by 2002:a17:90b:5543:b0:3ac:7556:8ee0 with SMTP id
 98e67ed59e1d1-3b41c8d9bb8mr33848151a91.19.1796060378027; 
 Mon, 30 Nov 2026 09:39:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm56117068a91.17.2026.11.30.09.39.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:38:53 +0000
Subject: [PATCH 6/9] hw/ide/mmio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ide-resettable-v1-6-b4601db78a8d@gmail.com>
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>, 
 qemu-block@nongnu.org, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
mmio_ide_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ide/mmio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/ide/mmio.c b/hw/ide/mmio.c
index 00819d5..2f795e4 100644
--- a/hw/ide/mmio.c
+++ b/hw/ide/mmio.c
@@ -51,9 +51,9 @@ struct MMIOIDEState {
     MemoryRegion iomem1, iomem2;
 };
 
-static void mmio_ide_reset(DeviceState *dev)
+static void mmio_ide_reset_hold(Object *obj, ResetType type)
 {
-    MMIOIDEState *s = MMIO_IDE(dev);
+    MMIOIDEState *s = MMIO_IDE(obj);
 
     ide_bus_reset(&s->bus, IDE_RESET_HARDWARE);
 }
@@ -150,7 +150,7 @@ static void mmio_ide_class_init(ObjectClass *oc, const void *data)
     DeviceClass *dc = DEVICE_CLASS(oc);
 
     dc->realize = mmio_ide_realizefn;
-    device_class_set_legacy_reset(dc, mmio_ide_reset);
+    RESETTABLE_CLASS(oc)->phases.hold = mmio_ide_reset_hold;
     device_class_set_props(dc, mmio_ide_properties);
     dc->vmsd = &vmstate_ide_mmio;
 }

-- 
2.53.0


