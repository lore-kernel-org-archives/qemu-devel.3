Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BDB606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSSJnZk2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzRf-0002RI-DP; Thu, 03 Dec 2026 00:33:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRZ-0002Ih-LZ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:33:21 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRX-0001tH-H0
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:33:21 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so2846160a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275998; x=1796880798; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a9gciEts1FoJJEMrplzJFycFV9+BZMmKIXA4M5NAu7E=;
 b=wSSJnZk2RcnGW1V59bMMyN6NizPQ5lC+66kt4NZWPIms7T4dkgW2qyZM7QzY3HqdRy
 ReY437hfa7Oej6RuPCnEDv7XYbT/Np81+9UMGbPnRkDMT2cDIQkul30W1hj6LMAWZ8Dw
 zi5a/RAp02bK5ZHa2skYa3mWH6Gg2NFBYT73jecRvGeMlbYF7dB/7hAs3vavq/LFqxdo
 o5kSmwNSDDMcolaSAKlSnO6RPzYEJ0kQIcNXkrZXaXXac6Gk03X9UrS9g2y2XnM+J1XJ
 FQoVYRJIQ2dcQXs9Wadk1dcTSHKjJwDvq7m0E04+1xwhqyHH+aMkn6u56W0tEc6I/sJ1
 HgOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275998; x=1796880798;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a9gciEts1FoJJEMrplzJFycFV9+BZMmKIXA4M5NAu7E=;
 b=KeR28nMGKpLSsEnKDGcFSWMKlEOiQ1QSgq9BHqvQlt1yjEi6Lvy9a0IiUpmG1sO6WC
 8vMigywz0MlKpCCoojdOi+S3hW+g9DxDD06Kvs9Jfjc7lCXmj/9pUmopUwf4mDwvW8UX
 xLR3Mk1bpuxazmRCebpcMLa+CzQlhOxSEbt/nALTT5B5eLV7WmtSsKxUdrPWI+AT4AwV
 NUqbC1i29WF/myiPVFC8kMrGIHx+Als7bHqxUkCNe1SK39mYWa6ygAUYu8fQriyZq235
 dle+k4GXUroLbhgoxygoKVcMsOoai/U9vYcZTNlCMqCobsqDd39EnCCabPNExP5Dzp2S
 jg6g==
X-Gm-Message-State: APuU4Z8sULtqq4oGtN41TjNeLVnT5V5a61KgZOjtZ9596FsyyUDhWSV/
 roxbGkvGIFE4JSESJibeweJTKMgg4VLHAMLRaNtv9TdkhwTP7kxzXgOT
X-Gm-Gg: AZFdTZce0BoHUwDRTlibXGEdNoF02loh3uDPgKrPuzzsSggsSlUtSwMVGJoFnJK167y
 C+xfRgg1GFWj6bMYl8Mm7y0C661HIUqLLIQVFrfZMgK8/LEcxvmZN8r7amCbVed1n7YMayGML6u
 MMTg3cM6gUmK5Bf88i7iC4u/33QFMZaN5xtlW/medoJrCSAPW2E8YR8VmanTV8EZt43ayKPrQ0j
 CDT9G37QZxWegJqFjKLhVYWkPpKWWhLqLTbWSTIFqpj5uNb3aFnve9IzG4dvQRjHWatki2lc6AB
 0g8QPA/vflclbdefXfl8ZGD8M8RdslWPx+HqFfSfxWReJQckVsMoYRFKPQrDVpCVY1l16/5j/fe
 SwZavB5dAGZ2NgKLn39B0GSAAJN4UvpGQ5+xmq/tdLhLYtKUSqT7ID6kmGHQ2YGnSdMly7iI1Xj
 KC6hPQBRdjrquxVXwaARugoaNJq34sknVFkc+Tb16UrBnV1MGwJwNAz3nPsptMof6Vx61aGcN8p
 60zDgR5LZU9PPhCqs6uVjDFcxxqYO0UQRDm8iAoI9e4PxLzHDl6LLQ0jq+qnmsaIZeiUAAVISNV
 jcveXcN677kKWdFogt0sA6236BQt2Vgrwn8mZiRl67k1aqtNkg6S8os11hTZjEF03BklAxpd2BV
 dmeZDwDvZy09vxHdblxwABifq11/JBmqMeyzKLhlSjs8RPL3aACxa
X-Received: by 2002:a17:90b:4ec4:b0:3b1:7329:a127 with SMTP id
 98e67ed59e1d1-3b41c8fe148mr37849412a91.20.1796275998224; 
 Wed, 02 Dec 2026 21:33:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:33:12 +0000
Subject: [PATCH 6/7] hw/intc/goldfish_pic: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-misc-arch-v1-6-d4a494311707@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1031.google.com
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

Convert goldfish_pic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/goldfish_pic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/goldfish_pic.c b/hw/intc/goldfish_pic.c
index 16f351a30d..d2fd0206bb 100644
--- a/hw/intc/goldfish_pic.c
+++ b/hw/intc/goldfish_pic.c
@@ -133,9 +133,9 @@ static const MemoryRegionOps goldfish_pic_ops = {
     .impl.max_access_size = 4,
 };
 
-static void goldfish_pic_reset(DeviceState *dev)
+static void goldfish_pic_hold_reset(Object *obj, ResetType type)
 {
-    GoldfishPICState *s = GOLDFISH_PIC(dev);
+    GoldfishPICState *s = GOLDFISH_PIC(obj);
     int i;
 
     trace_goldfish_pic_reset(s, s->idx);
@@ -188,9 +188,10 @@ static const Property goldfish_pic_properties[] = {
 static void goldfish_pic_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     InterruptStatsProviderClass *ic = INTERRUPT_STATS_PROVIDER_CLASS(oc);
 
-    device_class_set_legacy_reset(dc, goldfish_pic_reset);
+    rc->phases.hold = goldfish_pic_hold_reset;
     dc->realize = goldfish_pic_realize;
     dc->vmsd = &vmstate_goldfish_pic;
     ic->get_statistics = goldfish_pic_get_statistics;

-- 
2.53.0


