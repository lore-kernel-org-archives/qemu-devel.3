Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630F0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiVKlCCK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSJU-00076H-0q; Tue, 01 Dec 2026 13:10:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIz-0006k4-Vt
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:23 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIw-0000BO-QG
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:17 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3ae691283ecso5772270a91.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148611; x=1796753411; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W32Rz9wyGNCPybg8XMUdIYhdShmUqkuR5s98KSMKEXM=;
 b=JiVKlCCKQp2I6YGSyiLSWu7TSZiyhHs14rrd1hwGCKokccoqT5FYk7KWwdC/x7ubs/
 UMFHBHmUyHvwsRGAoBxg5u2eTJ1fcyEqwVmZq6lI9dIFcknH06gywauvr1Rizs1ukNmh
 +haFJvAzKnhMobRIB7qC4aAtP545nmA/L53/M+LHf6/K4qiLxo0c0pUa+zmEl1VN+//O
 j9B2tKqoOFOH6qF3/ZDaWqBQ25hMi81HjAHIjR6MA2GamBnw2I05uqZp5QaBntdPXIv4
 c8k7YsXT/recA/gMbh6veIl2EDqTv1Cs6QhdB/OSsGQ6NgWjJtNL7jr9GwMw7NCTHeFY
 zwww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148611; x=1796753411;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W32Rz9wyGNCPybg8XMUdIYhdShmUqkuR5s98KSMKEXM=;
 b=sq9NUyMny5JqSsox5Ejwq8P7wjBmbfgdAaqhbPrvejJHJ46mnoenoTs/0sKrXJPL4G
 eWRg4Iv2gf2+o+63h1SxjqHJQIoPRoJwaPO95T6Ihzztjpxd7ljmN6PFb6S8dy2u1/9j
 kZWiMRMoNXnH5GIQFNUplAFbDR52jQ5oJ9YanLzzcAOIpLf0pbkWozcP38KZYseDAQB/
 qXZy3IR+h8e+n5RwJSYjpJSRKzbwbrz79QXnh+lw+a/8EzpYlSrq6d6B2L7QAr67YJ0O
 bJ3Fn1raKe94vZPgiLCiTDuQ/75Nfev7aqPQLayRY/WVwemReAzcK4sPWjybZkxhgmhm
 jvUg==
X-Gm-Message-State: APuU4Z9bbUqyCDXD40z+rwbhAUZ3gxvM1hI6zfBkJO7U4zWQt/jLCQ4M
 3OXSIbcXs9c/AqhGE2KWrTYBoInLbOim7as3Ggd9Q/Fl6NASelyK+inHx/B+hQ==
X-Gm-Gg: AZFdTZeUstKHNkPyDGQ2PEtP77QLXGat1uc4YpeZ0Vv13JHMmC1wnsLGUG0aa9s1xR1
 xrnMuKb9lMqnY+lVcgemUKVhK5y+Velv9GkoXi6PeLjAJ2KvzDSGZIC+717A9jIQ4y+QFw1QVV9
 w+lBOt6VacWByoSzAsYBhyzzQYM30cFzQOaTnhlHe90UBsd7CPmLPDl8sn2Frm5oXn+N2WVfNu3
 yc7n3wY3fELME3ClJjF6RTU16Iw2s7v9P/6UwFjnI9vW9ynaoLrGdsEga2bpWRWjuYaWAwpUBrG
 TvNfj3fzRn1WIaEkibQoM3GRG5OGUcHkOVOODs8CpiJuf/Qx2YvTM6sAv6/60czuQmIO6t5AxjG
 BV0sbaCnGvs0zwE7PtXucstAndk4S9nuO7IwNQ+vjqDHfeXER7Klmic5gKxOHy1VKlXMAZNjdRi
 Hn/V6ycRVv64hxd1qr7tSSxp4zFJYLoFtd+PPKb3QKitQsEHqTAzIg+lyG7EDixdUEWaX5AE8OK
 dLRrOV1v4TsvpckBYtFkJn+yVAc6BnWBP5cr4KZMoDlQ3vU5BLuKRpXabsq7wNlEzRAdkg5Tp29
 sOBnvigr3fPmvBJkzvNlZAT0HHWQ7WRISFYMu1oVUNj+I5TAQ3C8wtGvGM0unOhnPy4LGii6dwj
 KPrACzE6AcQOpY8rKE0o1vIyBa7Nq/w0=
X-Received: by 2002:a17:90b:3e48:b0:3ab:55de:e089 with SMTP id
 98e67ed59e1d1-3b40a611fbfmr28940188a91.40.1796148611234; 
 Tue, 01 Dec 2026 10:10:11 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:10 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:07 +0000
Subject: [PATCH 05/10] hw/dma/xlnx_dpdma: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-5-947a4c5ec46b@gmail.com>
References: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
In-Reply-To: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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
xlnx_dpdma_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xlnx_dpdma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/xlnx_dpdma.c b/hw/dma/xlnx_dpdma.c
index 9d8e759..ee41c8d 100644
--- a/hw/dma/xlnx_dpdma.c
+++ b/hw/dma/xlnx_dpdma.c
@@ -576,9 +576,9 @@ static void xlnx_dpdma_init(Object *obj)
     sysbus_init_irq(sbd, &s->irq);
 }
 
-static void xlnx_dpdma_reset(DeviceState *dev)
+static void xlnx_dpdma_reset_hold(Object *obj, ResetType type)
 {
-    XlnxDPDMAState *s = XLNX_DPDMA(dev);
+    XlnxDPDMAState *s = XLNX_DPDMA(obj);
     size_t i;
 
     memset(s->registers, 0, sizeof(s->registers));
@@ -597,9 +597,10 @@ static void xlnx_dpdma_reset(DeviceState *dev)
 static void xlnx_dpdma_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->vmsd = &vmstate_xlnx_dpdma;
-    device_class_set_legacy_reset(dc, xlnx_dpdma_reset);
+    rc->phases.hold = xlnx_dpdma_reset_hold;
 }
 
 static const TypeInfo xlnx_dpdma_info = {

-- 
2.53.0


