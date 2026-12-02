Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CD3606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsajH2T3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYh3b-0005fo-TT; Wed, 02 Dec 2026 04:55:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3Z-0005dn-NR
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:55:21 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3W-0005YZ-8Q
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:55:21 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8d2d4cdb478so2786265b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205317; x=1796810117; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CcPOtIhU6eKtNzRcT9aBDIbuSIEJx8ILd1/1f/WWvY8=;
 b=zsajH2T3I42BquL4wpQfWeG0KnkU0+d5I+WZXJRPnUbo87buJCB3W967fgLkPAe5/A
 WYLWbnn4RB7xvcxYLHrLrush0eLZeohR2gOVvUu6+J2R6F5QWWhWtyOuBkDOBGLxNZGB
 I6NoUSX2rEHNbsqgKPzLupOQ6f6ZRa+g3PCq2iZX93CiHFdm0xQoNbKssA0IFMnZSv0v
 SzAen7W95FJbmLu3zKMCRQ1ByJYUpQ/VvRPh0KH/ciFdhSLW8dyO53oh3CTArDNnYcG1
 d9n9FYIgilcLLzXEYN60VXTuGkoDbE5uVnonNzVKggkCCYSACkhmm83JMH9BvK76keCz
 jIDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205317; x=1796810117;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CcPOtIhU6eKtNzRcT9aBDIbuSIEJx8ILd1/1f/WWvY8=;
 b=Yva14xrUaIXyvxbfWWQVZpiM0j+gnvRvWFi+865en+cR1l2WOIv3QePqTo/rqeYQw4
 iFsSFGtc/216ey1C344QChrXOt8st+1VU4rjrgcBKXJYcr+uZv/bacK11Iliqg2en1Re
 NgXjp1S2gAbZ0nZzA7k2FG8YCN7QMd6VYzSeFScvN7DbaMVGPbGAmbgQczmE/6cejzZj
 egO2YZP25kU0idAbtaIa3eLBvu90MLD1Wr+Uuq4+GzJNHqPFxYd6sGRe27URryEcApDI
 KGQO+PGidb4mnfnFKoaoS0cEK9sBNcvNbGCHSl2tMvTz/8DlqY0Pkmk9zI3RrHil7W4S
 Km+w==
X-Gm-Message-State: APuU4Z9DsfpsuBfWBxa1OqhIl4XcPuNKrkAzDQTywGsV8Hz3Afz6VLnL
 QIHqaqMilzSFzIHo7JWbcQVxneXHYqH66c8wq9cVmYSJfto/flaLFZmo
X-Gm-Gg: AZFdTZcI8eRYxi7742mWmhR6wRW6n25VeUdvnU2n4sAaNLnBqa5XmKNVtqFHNVYE5wM
 l+ntLSdz5Xihlbzc6Msa3ffBPaBJPmVyXpRdMFN7V2fwiYCZwtagJeMyrePiWkLsWNpOWsJqAy+
 qOnchUB+rOoQQTkeFaawLkNrKsNNEnaC5eLgENiYEoNvtxangJdeB8iVExB+91X0x32qHTucuOD
 gK9B5fE2z3q2N8WBgbymoIziZlCqjQB0CXMYUfQpWJMQWLJnONmMFTYSLMw7ell2X6WoblmfOBg
 ASfhlqhdqMIkU3KFg5GD9jDSiegIsEf2lo3BwEjYgSSvsJOE/9fuhuXmmbYBrsNRiGxTPyvlPZz
 lKw9HfM0y0lyA4pmr4s1Yxgk3KCNSCnVvFjoKfa+yLCHT9vsyyDWtqUSR8IfC2TMTxWnwNRFiKN
 nakf/rtu0CLX1gjXIv/OtsAyCjNMyQGueU2EAjL9qHxdv53GN+Hkn0lHMR85aVWMbLpG0NCEXwd
 PN3Y4IzicwjW2YGiqLWbVMxXXkslUTTTCdhj/VMB9QearoNqAbY00dMSP+w1IUix20pMsNalfQj
 EgvINU2s5a0PZNefTFmj2AmRaz6k36xjD26XUwAw4Ons21AsER5dy4D56NzZ7/aIwEO3OSpyU/x
 ABhoto6+fIDCaWDrCSGE5tyt4gWZKJV0=
X-Received: by 2002:a05:6a00:2d8e:b0:8b5:b10d:3c0c with SMTP id
 d2e1a72fcca58-8c876740f69mr43306074b3a.0.1796205316681; 
 Wed, 02 Dec 2026 01:55:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:13 +0000
Subject: [PATCH 01/10] hw/char/mchp_pfsoc_mmuart: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-1-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x434.google.com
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
mchp_pfsoc_mmuart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/mchp_pfsoc_mmuart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/mchp_pfsoc_mmuart.c b/hw/char/mchp_pfsoc_mmuart.c
index 6673721..ebf3b11 100644
--- a/hw/char/mchp_pfsoc_mmuart.c
+++ b/hw/char/mchp_pfsoc_mmuart.c
@@ -69,9 +69,9 @@ static const MemoryRegionOps mchp_pfsoc_mmuart_ops = {
     },
 };
 
-static void mchp_pfsoc_mmuart_reset(DeviceState *dev)
+static void mchp_pfsoc_mmuart_reset_hold(Object *obj, ResetType type)
 {
-    MchpPfSoCMMUartState *s = MCHP_PFSOC_UART(dev);
+    MchpPfSoCMMUartState *s = MCHP_PFSOC_UART(obj);
 
     memset(s->reg, 0, sizeof(s->reg));
     device_cold_reset(DEVICE(&s->serial_mm));
@@ -124,9 +124,10 @@ static const VMStateDescription mchp_pfsoc_mmuart_vmstate = {
 static void mchp_pfsoc_mmuart_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = mchp_pfsoc_mmuart_realize;
-    device_class_set_legacy_reset(dc, mchp_pfsoc_mmuart_reset);
+    rc->phases.hold = mchp_pfsoc_mmuart_reset_hold;
     dc->vmsd = &mchp_pfsoc_mmuart_vmstate;
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);
 }

-- 
2.53.0


