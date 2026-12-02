Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACABC606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUKUpEq+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfOi-00061n-Vm; Wed, 02 Dec 2026 03:09:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYfOh-00060f-Lz
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:09:03 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYfOg-0007sZ-7d
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:09:03 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso6206597a91.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796198941; x=1796803741; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lbGOhSdr+j+l52tn1T3ny2x/97UJDSkxKdMhd7CHRmM=;
 b=QUKUpEq+DgFILFDNfLk99ACXbpwzm4vkiKGNOt0LHeO875mpkl1H2CJQV8OzuYpf2B
 6mk4OQqz3jkwAQe2XuDus0Y6jb6xHq9RuEQ+IfGlsMnz3RQYKnApZTEmEQBMayDajRkx
 p9bENnLyo8FQ57meb1H1mYnbCMbtdv7yaM7sMO3rZneaBlpFERwRcYXRJvRKYPid6m7H
 G1ScKi/TndebCS/UkQNfQAw6Ci4375pFu6DTkGTXD9LPcCN9FrWHDCnwir15fg2cum9b
 8C7lVMbZ+inSE/MYGL6sgQdHoSwuCRvsQxl15/dTM2CN9bOHkToUNWfLXlCIIzrZp4Sc
 tP1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796198941; x=1796803741;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lbGOhSdr+j+l52tn1T3ny2x/97UJDSkxKdMhd7CHRmM=;
 b=ggoIDDblQzo9pIncPxXkHAyfpzFfmQeUHP5UedqbmjNrx4SAuYxFv2yx8nWNaov2ou
 5paC9Jv6n7YappSGhxWCK5cNUTSIvKsXxQoFTnAhHL8h5R9DuDNEBd8bYPed4Ru8NEOh
 O7E8U/ddodJOUHcaNxVnqLC2hGspinoFzoar1qSD5ItVqw+RqfhZ2NRIYBDXiu3GwiSS
 EQRAZ48EXm2f6QHsMDJgWw4J7/13lzfojV2XdUYEKTyF+qP5NV9EO3NE/nLuKwOCKsa8
 Nv82phI5ksZ/2mpbYcW+7+PxT1q3AUNSMuNj6f656kfgwk5WeL+ObQ+2+I6zZxEaFAbJ
 TCgg==
X-Gm-Message-State: APuU4Z/zZEdbQddI48Rkmrvh3U00+0pBVzq8ygwj42HA25qQaR0mWnBu
 nH8Tdr+VwUmVu9CUAdmoGJIoJ0djLl8DgFgPKjn65yx5oGSQyWTdZTpodgAcDcKc
X-Gm-Gg: AZFdTZdNN6Fwo10L4KZU6G4sQ/dy5ccu1+nKlIbmssxa3WiSqKYz3xlIWvbV2p87pID
 S6mhJm5mOWusVJyBHoEtY65LFvyVsWF/wCjnL0A0U82V4/vY7VQcxuc1+IYVIMCOROsuNiI+XT/
 7bzAbiCADVZErGUlRJ4ODdwUa1uWU/1j6PgoGaigNYgRsqZV5LM1zsUR7RI7kzZ/F5s/5UmuNn/
 QPesxyIOUpd317l3l2dmHCbeKo38NKROkf1/L96Z3OZsGhMn/mf/0sKASRnfEi6S8eiO8YxPCeI
 0FKuEYPZf1cgf2S3ei5BXzXy0FLmDhUX76rJg0/St46wYcjw47WVJuwDwrYRcK6y8GMxVIB5CG7
 F3NIRfbygXU2z+tNcoxQIC4N+alAzk9OTGqB2RByHZzCEj5sArarCgCxfKxGos6W+kw3gMwGpo+
 YpM1WeMvn3+ARYH5QrN0DcJ+UZogBV4k4lMZL5z3LB25gxIWKmPoNG/AnGUH8JbV4KEYvhr0zHr
 5x1lb1blZkL9ZsGOcVX9ymrVyNIuvFbA51+JABpYtF7PRl6RZ4G4Wjg/TpHzXQwAJalaaqq/n/n
 i9rXhUBW9eU6Kj/rsp+6LbVunmW0VG+tS+BaYhhFvN6VzsGZiHJSBuCt53FrTGzpOOPLsVREcvR
 bq64fNKx4q4r6vu72RUBXP5YIIqMiWaA=
X-Received: by 2002:a17:90b:2507:b0:3b5:728d:2d1f with SMTP id
 98e67ed59e1d1-3b5728d2f8cmr7456474a91.35.1796198940668; 
 Wed, 02 Dec 2026 00:09:00 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b53479b149sm27891374a91.6.2026.12.02.00.09.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:09:00 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:08:58 +0000
Subject: [PATCH 3/4] hw/misc/macio/mac_dbdma: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-macio-resettable-v1-3-29edd4e17400@gmail.com>
References: <20261202-macio-resettable-v1-0-29edd4e17400@gmail.com>
In-Reply-To: <20261202-macio-resettable-v1-0-29edd4e17400@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102a.google.com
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
mac_dbdma_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/macio/mac_dbdma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/macio/mac_dbdma.c b/hw/misc/macio/mac_dbdma.c
index d00181b..6fb25da 100644
--- a/hw/misc/macio/mac_dbdma.c
+++ b/hw/misc/macio/mac_dbdma.c
@@ -858,9 +858,9 @@ static const VMStateDescription vmstate_dbdma = {
     }
 };
 
-static void mac_dbdma_reset(DeviceState *d)
+static void mac_dbdma_reset_hold(Object *obj, ResetType type)
 {
-    DBDMAState *s = MAC_DBDMA(d);
+    DBDMAState *s = MAC_DBDMA(obj);
     int i;
 
     for (i = 0; i < DBDMA_CHANNELS; i++) {
@@ -922,9 +922,10 @@ static void mac_dbdma_realize(DeviceState *dev, Error **errp)
 static void mac_dbdma_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = mac_dbdma_realize;
-    device_class_set_legacy_reset(dc, mac_dbdma_reset);
+    rc->phases.hold = mac_dbdma_reset_hold;
     dc->vmsd = &vmstate_dbdma;
 }
 

-- 
2.53.0


