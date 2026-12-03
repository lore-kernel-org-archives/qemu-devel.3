Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BC4606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sr4UIN7L
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzRY-0002H2-Bf; Thu, 03 Dec 2026 00:33:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRV-0002Ei-9g
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:33:17 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRS-0001qx-HM
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:33:16 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so7613713a91.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275993; x=1796880793; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X4vjHyQvqCfAwsOmavF6NyOmH2yNo3NXaQ7mRjIdSTg=;
 b=Sr4UIN7LZB393NdazDKNq/tWGZgFHjIbO9nkGAAQDtXwu79Sa5tzeEwZ9oqd15HnMB
 wxLTg+iGs991n3nlMAOgngJ+cr2GsA8qqM2xiSemHk2FUewxV+tWR1FV9fh1sq/aGbDI
 EswmZXqomSZ3P15cxF1Tdp/6lYUG7oOfK+SWXi2gknRmjZftB8cVzuPGZ8E7Z+bSjavn
 sTYjZ5tuuxonh3vKs/k2P5w7g3uFGfvYqBEzi7Iova3uxGs1U7BUlhuISkLcZh2WyTKY
 zFcEqMWq1OUM5onDzDrvSDEFn0bvUMvdSXsVMJbsGJYqA0anVZqwHzDHhfFG4iXPTEy4
 VsEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275993; x=1796880793;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X4vjHyQvqCfAwsOmavF6NyOmH2yNo3NXaQ7mRjIdSTg=;
 b=ylTMiD1IVVeXG/Wh+HoqehEqKCH+Gfw6FLd2aairBbfTPUfHR4GFf8g9VTg3ZNKoAG
 6tjAb+fHAB755L5l2Y99THhrAP8I1rV9ARk6GabOSqoHwTlYSCW7NIQymMUwBCBKHFbt
 zPAAo4IrS8fJwvNTr24RGp2FI1SViiir1HWAQSHLeIbAeUv+MCZksfPFlDfi4W16Ndlt
 2v09unk6MEdBdg4ayyl39VGgkud3+5Xr2FFmMmANi6EraZvnyaOB8fwU1efjTmrPbU/z
 cW2JuCV6ZWRW0+3ZA98VsKKoY5c12FViXwSQjoRJyFMazrgytONArOw/0LHKbqeQskjc
 d1qA==
X-Gm-Message-State: APuU4Z/XmPLInFMMALlnPsySXF8dQKsAZ1pnNSK13tTlSKfxZnaqDMlK
 5g1vAh7FjwwTAtHA9jEoeVx0QBTxJBeRWkbGRCh149Hfo/4jGEk7af0x
X-Gm-Gg: AZFdTZdvBXem2X1vu//BgyJTal46NxQIqqcI5arXpu7Y00ywDVgFGbADlR0dEhieZJQ
 izRFnhohvVvqKNF54LogWUN61d5alRygzm60y1IsWtni+iFOs/eJ66pdZB2E72rmDarEUnxLqTd
 EqWw5YxPY94GXeozU+XLPu7OlsSDvwZTTj6E6qNQN/9KjcaM48cGCe4Yf8uTiWgfjBqUeJkLtu2
 0/2ShaccXwiLqEDciVuB5YNwYQTsRob7TkqpfgvlDRVbwrzoLL2cHfZobotYs3Lr186aqu5sfWY
 Yd9aEkHa1FyuFJu+bjI7W3k1wEkyMHtSSJXG8cQ/PCReXGbYJ1LKOSorr2HTPgvJg8fI6WNB4uv
 wQUnb6An856c16rl+m9eru66dd6xIW1tiF4gi/CNf4sZmLo3yz5mq1Jqd/twDWP81U48VG0jVBr
 1Bn4Y4aOLVueENynGfOkr+NO294MLOngbpP+j2RLVbgiAY6jv+0QnwA6KHmLiiwyYnkka21QSrV
 m+2Hzwu9FsK4LcCv0gE7ZQ09FEVKmixvD2bPcSzaSclsIl8JvLswgMYjMX+Zd4yxClqx31Q+HUZ
 5bs/Cd0JYBY53TQqq3B8JA0g9si8ch4QJsOHAUNUZhvVJdN62CqpcAymF0i5YucW/TmvlRYCGTg
 of8uEvA7iBaPcQrNLil7jnszs42kCggo=
X-Received: by 2002:a17:90b:50:b0:3b4:1926:9eb5 with SMTP id
 98e67ed59e1d1-3b41c98a1dcmr39819934a91.10.1796275992828; 
 Wed, 02 Dec 2026 21:33:12 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:12 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:33:07 +0000
Subject: [PATCH 1/7] hw/intc/s390_flic: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-misc-arch-v1-1-d4a494311707@gmail.com>
References: <20261203-reset-intc-misc-arch-v1-0-d4a494311707@gmail.com>
In-Reply-To: <20261203-reset-intc-misc-arch-v1-0-d4a494311707@gmail.com>
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 David Hildenbrand <david@kernel.org>, Jason Herne <jjherne@linux.ibm.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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

Convert s390_flic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/s390_flic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/s390_flic.c b/hw/intc/s390_flic.c
index b5256b3ba8..d52390eab0 100644
--- a/hw/intc/s390_flic.c
+++ b/hw/intc/s390_flic.c
@@ -337,9 +337,9 @@ bool qemu_s390_flic_has_any(QEMUS390FLICState *flic)
     return !!flic->pending;
 }
 
-static void qemu_s390_flic_reset(DeviceState *dev)
+static void qemu_s390_flic_hold_reset(Object *obj, ResetType type)
 {
-    QEMUS390FLICState *flic = QEMU_S390_FLIC(dev);
+    QEMUS390FLICState *flic = QEMU_S390_FLIC(obj);
     QEMUS390FlicIO *cur, *next;
     int isc;
 
@@ -456,10 +456,11 @@ static const Property qemu_s390_flic_properties[] = {
 static void qemu_s390_flic_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     S390FLICStateClass *fsc = S390_FLIC_COMMON_CLASS(oc);
 
     device_class_set_props(dc, qemu_s390_flic_properties);
-    device_class_set_legacy_reset(dc, qemu_s390_flic_reset);
+    rc->phases.hold = qemu_s390_flic_hold_reset;
     dc->vmsd = &qemu_s390_flic_vmstate;
     fsc->register_io_adapter = qemu_s390_register_io_adapter;
     fsc->io_adapter_map = qemu_s390_io_adapter_map;

-- 
2.53.0


