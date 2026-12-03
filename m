Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5469606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D65q+XyZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYz20-0005HM-Ca; Thu, 03 Dec 2026 00:06:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz1x-0005Fm-60
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:06:53 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz1v-00081Y-6m
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:06:52 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so7292116b3a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274410; x=1796879210; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=34Sdm4RDfcL2KIe5pBXBDVLTvRKdpRwftkRFn2eGZRo=;
 b=D65q+XyZVwTAMnVOgC9G8n9A9nm7GJz4xJqujAdrdgfx8b5kJykyxV4e6fChRRNYVU
 MAtGxqOSeI3B0I+P6fAL28/WvDZsZBvCiHlRsuTjuDweJ3XzDPrrfsIjctj3VzUmiFRf
 WPTjPRCZdZHKPizSNZLMs2M4zIIDkeVb4BUstjes5mDr0owJGBB0RJZ1+bQHQYRDuUXp
 GSd0H7+jFH6LU9gkE6qYlCGMCjDHMvTLCls5aotA6v0C83d5I3YRLN88O99MJ/2MXTCa
 Epia13XbMUemqUHinWJ8EMflSRymGEBN+Y2hJ5UQm4b0n3nlzX+8VJ4VgTX9y9sZ7e+q
 dcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274410; x=1796879210;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=34Sdm4RDfcL2KIe5pBXBDVLTvRKdpRwftkRFn2eGZRo=;
 b=qaB4Dd+JXEG5DbUhaktnEfW/ywxo8s0uxz44nhgoHc53Fz0TPFeuoCgWjBXuFkidEL
 Y2PLNG0faj9NtVN9k7iQ9g2j0OMn14tzdVH5YxllV7ZyEXcz6qPTDM22FtT4Hnze5sqi
 /wr2k8EXm5yQGAmUZEOmAFuyPuE+FST45b+KiGhch4e5Ku1B6Vj2/FsWoS6G28A/AQch
 FqxCNnTPqjobVyrxCr3uMS1/6hebzoK5ENkBVZG4S6+aHGJiVbobaodY8Cqmvk7RY2EA
 4zsIqKcJL/wnOHnc5ajapK+vrctavGQht7Iip5IbGRt/Zzk/mzqPmsG0ofoAdS3fzmen
 dyVg==
X-Gm-Message-State: APuU4Z/s2eWYZRnxjzq1QjzmG+ME2W/EFatdOZDM5uvSZ6fnNUR7Pi/Q
 fYc/EUgvb+nugLiqwgoVFLH/1o23CsOzMaCpAg1bx8vXhXSntLKNjyo9
X-Gm-Gg: AZFdTZeitl0WbTv8ZvSL3xPz/TMGmLqRKceBlevVtxa8dmBDq8M73mZ58R2yaxEhm64
 76AzhGqb84ESumrGeIPGmyzFNAZdjTdCEEPykinKj0ZnUXKj9vO9Q7sFWadSgIEunTnpCMQwvUf
 rPXaUVSLxCIuEBs3HFOm9L6Yd/LrSAFpnUj759C7xINgju9ghQ5yLbGYjTYGm5X3o/ttI8GxovQ
 3hYMCy1WouQhV3SvyMZuOjPLnJuc6VaXTbNMtFKQKiaTP7Tzu0YaqeBcx9vmjpV7AxXYAUaHGxm
 6FEJBDYzS/ieMyT5mui4hcaUfX8PsUf8hZKgWGEdly5IDxkNoYiHqHXMoyeg3aPZhZ06wa9atLa
 rckk0qEyO62QEolQxiJRgdjgWHFYHr5gGrXne6FI0hflg2wI9x9EFlgE9Exh+StXky3rq4m3CGF
 CKTF1Uburtz4z44nJcMSl6Y55RW33wS6lWsT0HnwHAOtCWiaureyfQMBmyiZzFEOIirKOn8DJWV
 2XPaDXrucGQJ7ham/IfwLwSNgQRHAMD3TZ5smSRWg8ycj1tJXcTrJ0+dHlyBq2vCRhWgkmG9a8G
 hIEaMCQFuk2u1TaLyyBJtCpbojO1gYBQ000FFu1aXHWhzA7Ec3nVp1KFwhFhJZp9DtFEXQBEydf
 CXp4caS1GdhZnZGlZpupbmyRt02AyWRhk
X-Received: by 2002:a05:6a00:438b:b0:878:3538:8f7a with SMTP id
 d2e1a72fcca58-8c87ca5055dmr39802674b3a.40.1796274409799; 
 Wed, 02 Dec 2026 21:06:49 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e457d1sm22550837b3a.30.2026.12.02.21.06.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:06:49 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:06:43 +0000
Subject: [PATCH 3/4] hw/intc/openpic_kvm: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-ppc-v1-3-7d74a81b7e9c@gmail.com>
References: <20261203-reset-intc-ppc-v1-0-7d74a81b7e9c@gmail.com>
In-Reply-To: <20261203-reset-intc-ppc-v1-0-7d74a81b7e9c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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

Convert openpic_kvm from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/openpic_kvm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/openpic_kvm.c b/hw/intc/openpic_kvm.c
index b099da20eb..05301509a5 100644
--- a/hw/intc/openpic_kvm.c
+++ b/hw/intc/openpic_kvm.c
@@ -76,9 +76,9 @@ static void kvm_openpic_write(void *opaque, hwaddr addr, uint64_t val,
     }
 }
 
-static void kvm_openpic_reset(DeviceState *d)
+static void kvm_openpic_hold_reset(Object *obj, ResetType type)
 {
-    KVMOpenPICState *opp = KVM_OPENPIC(d);
+    KVMOpenPICState *opp = KVM_OPENPIC(obj);
 
     /* Trigger the GCR.RESET bit to reset the PIC */
     kvm_openpic_write(opp, 0x1020, GCR_RESET, sizeof(uint32_t));
@@ -333,10 +333,11 @@ static const Property kvm_openpic_properties[] = {
 static void kvm_openpic_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = kvm_openpic_realize;
     device_class_set_props(dc, kvm_openpic_properties);
-    device_class_set_legacy_reset(dc, kvm_openpic_reset);
+    rc->phases.hold = kvm_openpic_hold_reset;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
 }
 

-- 
2.53.0


