Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FACD606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5Ai9C10
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSjr-0002ht-0F; Tue, 01 Dec 2026 13:38:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSja-0002cN-66
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:37:47 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSjW-0007Ki-PD
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:37:45 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so51812165ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796150261; x=1796755061; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W10Y8a7OgUdZdU01FmawbDMW95hQqtHezN3K/lYxcHw=;
 b=g5Ai9C10keyF/KsywpM37w+djPV8buvaXn595+GNrxFemmMpk/ocMqO1X7rt+bevJ8
 XGF1ysqV4mabfTcpHtez4u3qx2u9mXMuU2z4OuzuPNEk6qY6+g+nAhxFGa6cvGE1JAWx
 JQSUaI4GWtqnasGYdDaosKLBxrzMxTW8w7g/sXmPCxvP8Gq2fn8oIBILXun9QuMCH1u+
 /JAtJciZ1louQI+ejKtAuWaswqhzr3RYHt3H8NBCqDTZ3Uc90J+jkKyeKPYoCzusS9R7
 y9FOuFgFN98SCEy994qe0+gPQ0ZfQ7bdXtrRuzZ4Rb4mCRPxBeNtFF/GpKwXHfxjCE+/
 /X3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796150261; x=1796755061;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W10Y8a7OgUdZdU01FmawbDMW95hQqtHezN3K/lYxcHw=;
 b=1OPv+prSqR1m/ZJe8DVr8abN/crJyuvuNYFQV7610/n4PSriTTg17LbD82n2P3irHu
 6X1zMjt43jLcv9t4xiObygMLVmXOZ4RRnhnTOwM1+kXBpdac+BWVNiDnLDcNoFA5KRNa
 Jcax9OdvoKdtsIv1LK58FFK8L85S8hKPAHI6bTTjdwqhfQnNaybpEP5OgsfIlTN/wIK3
 hPUfcVYuPnX18cKoqhqnJsVkK6zi2JBUwLSFxQNV2GJHZX9FwzJ9I+HX6BvnXKxMnKRW
 prMdgpTJCl53EqbpL+KGrF4XK0RfcP8qVth2lEcqCw13BiK8Cbc1fPgK4UpP8mM1O1nv
 kyEw==
X-Gm-Message-State: APuU4Z+D21p7S/rDiOJg9OrjgEOBvmpC8rE4xKQE8X9+/7yDZulr3g7K
 xUXUFS2lKwTcIDoKwBVK7Db6jfD8hN9fHL0gJeIDLr9PPOURrCxVCjR0IMdF6g==
X-Gm-Gg: AZFdTZdaKurRZzrvpW+fl9tsj5PwNxEs2ErGt9oHKd0pF9wdGCXNVq1AhpZW54oE+kQ
 GbowQ4l466U13C/DqDTF/uRxZlCRhKKHhpP+6KiDtNZbyOs7kUZpMF4rS0qa5kyJiSTRZfJMIaH
 Qiqy/jIe2b9nm5QO2ia0PHFtuECAOUwz/8TuBRVmbSkRKlU2NeD0YI5W0FQg3ZrCtehqkylKfYB
 aA3wrz2YeTSrxWpbHcztbH3Dnv2cZUlAi7zQQZxRgtTmZ1JD8/7pUDufgrLfJ6L0Z+4bB6mnoBQ
 yP79KLIRo4OPOUSE79CESXJaTQmA3qOUP+g3cxs0sqT3YWWeeQv4peQCbf5/lHJzEuLrs+crfBW
 DrFznUNcBc0lgkOGa0VEnHqAiU/WoJN0jQJUgDVq0SmpRJfK5znrkxSIRj9nEKUaT6SNaPFllVv
 hmOGzbyM5BY41/uqTpX0e3jQz/Y8k5JdvUKNEb2Pc+4wQfa7cg3vdJXGsNO9fwtAPYFG6vt5i9S
 +l6P1kff6Jduj0wbVw19IszcE1Am1blPpYlp6a6A4Rr6fqNmd9GNT69+kmRePOStM9hTmO5ZQ4p
 RBK2p6sBInC5qFmplAkg5EDTBDaLyaX3zg2avhA/+/eCJ943LYbkWwhzTkCUyioTpw0kN5OPpK1
 PN5GqjDlpZfeiYiDo3WNnCM2kVkcPziA=
X-Received: by 2002:a17:902:e847:b0:2ed:3db6:2eb0 with SMTP id
 d9443c01a7336-2f03f1d63c6mr390992675ad.48.1796150261150; 
 Tue, 01 Dec 2026 10:37:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f17040cc30sm7805165ad.16.2026.12.01.10.37.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:37:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:37:39 +0000
Subject: [PATCH 1/4] hw/i386/kvm/i8254: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-i386-kvm-resettable-v1-1-533d6089e8e9@gmail.com>
References: <20261201-i386-kvm-resettable-v1-0-533d6089e8e9@gmail.com>
In-Reply-To: <20261201-i386-kvm-resettable-v1-0-533d6089e8e9@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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
kvm_pit_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/kvm/i8254.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/kvm/i8254.c b/hw/i386/kvm/i8254.c
index 70e8fd8..44a5bdc 100644
--- a/hw/i386/kvm/i8254.c
+++ b/hw/i386/kvm/i8254.c
@@ -256,9 +256,9 @@ static void kvm_pit_get_channel_info(PITCommonState *s, PITChannelState *sc,
     pit_get_channel_info_common(s, sc, info);
 }
 
-static void kvm_pit_reset(DeviceState *dev)
+static void kvm_pit_reset_hold(Object *obj, ResetType type)
 {
-    PITCommonState *s = PIT_COMMON(dev);
+    PITCommonState *s = PIT_COMMON(obj);
 
     pit_reset_common(s);
 
@@ -328,12 +328,13 @@ static void kvm_pit_class_init(ObjectClass *klass, const void *data)
     KVMPITClass *kpc = KVM_PIT_CLASS(klass);
     PITCommonClass *k = PIT_COMMON_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_parent_realize(dc, kvm_pit_realizefn,
                                     &kpc->parent_realize);
     k->set_channel_gate = kvm_pit_set_gate;
     k->get_channel_info = kvm_pit_get_channel_info;
-    device_class_set_legacy_reset(dc, kvm_pit_reset);
+    rc->phases.hold = kvm_pit_reset_hold;
     device_class_set_props(dc, kvm_pit_properties);
 }
 

-- 
2.53.0


