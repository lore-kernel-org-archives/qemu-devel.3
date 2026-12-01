Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FA7606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcfAS2pp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSjj-0002gA-Nz; Tue, 01 Dec 2026 13:37:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSja-0002cM-6O
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:37:47 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSjX-0007Kq-UZ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:37:45 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so7747288a91.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796150262; x=1796755062; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TRxj7O02ppqaeosKNyi8p2vcfQa2FGmyiD+sfNXnh38=;
 b=CcfAS2ppqedv6y4kXTilezCB9/KNNUplp+sEYZuyx/fnMApzURdzQKAUTzTe33VEnV
 FvpzFa+eqhpoQ051kAEf+Gc/qcgb8u+HuFj3YhXN+frjAUF0BppIFW0/okbr9QUyDjzm
 PuMNlhI+QOoE9LZCCaDWaFNFC0cxJehh7dMLm/xJBLVeODgVJ8g8gmyXhy/6JA5UdBff
 oPTxXeDssveg1EUqMM0Tv9bdgJN0JLBKhlrEG4eoJ4v411a7NmN1V0F7oRc/QfstWidc
 kiyWTA7trdt6A7k/VO7e2/icXJw6/Plr6U/FdsJDULxQ4ChzFlH8EJE3an078SVEzwe+
 EPFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796150262; x=1796755062;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TRxj7O02ppqaeosKNyi8p2vcfQa2FGmyiD+sfNXnh38=;
 b=UTiq4y9PfwkizdcCaFvQD5rAemxsuA02CDlobd7gfrQCwVpBfqFkIfwDxlAo32Jo13
 /+2nNrb2dQV4qKssbc32bmCoty/meSGq8fwn0UhHZm512sOXW7mvZicaLFzjTj3yb75U
 2muz3hZuk99u9sBtrpFN1rv8iEFBa364VtweQOE2gb93MfffrVkOfVeDFnQV3oB+Jrp5
 vzUWdwdnAV+3V2Au1Z1PKNxndZWegjI80YhepJo5rZ5+fgwx8goB5M8h0GPUgUA5Q37c
 NIvwedlDpGyXL+2rPKmrtoSdjNOY0OuE6iY31MHroyvhAXHuNUdf2UrKdsY0HMy7lgzJ
 tIUA==
X-Gm-Message-State: APuU4Z8Eb9lEWPy3SFiNrWg5ZbuCRSrG+oIr9viRSrQNDr+KLUuYe/TU
 BzcWmvl3HBbleeCEP3zSk91vKWRkA2caJsrQKwO/oZPlHYELxN0Q9ffn
X-Gm-Gg: AZFdTZcwVbAKFG75cjr+vo6aB98qbCsXWTtACwdI7Nbr92VDitEljYqTxW511CF1Y4A
 Nw4XWW55k53lh0U4LB6FyjuDp9gORSwq4+4ja3+KH13StKkGVQEgg1Ox18Xk344Ge9xKOgQGVjK
 4xQhA3/geanLhXAU35bWzBJFbJhJdXvuQz+hrr4PMvTO29HRTQbnqsda+QyzdmBTSprLS/61+0Q
 0iuXjzgtMqvVl3uzjPA1QqTLOYegyJZlG90m4Atg0Y+w5GrKu1yHN2eZFiouGsl71B9nJLZC5RE
 PSV/LnFdMZjnCAY6hEHWaQd8A5dVYzLV+JnVbTZvjxDQ0Ixl26mIHGnu1UVVbMdRnW6Up07ytf/
 rgnyID4t25+Jm4Oaw491tJW2itWY/GZPMOCYZzv2JkLZtDPNc9OpDNPzQqxn4JGCmWmCARJt8hm
 gG/T7g4NtBzAFzCvMNLLP3G4hEAAEAMHweNLlcoo9rZS3Jpe6iuNDewC41xO3+LbnLqUo1oHzeN
 QU//HbemNQXXnO7AoeDz+Y105hjEk8vTYvr4sQ5EqrRzGZ63IbPZUlNC+da4pGA8CIwR+XeUUrT
 gc2AKwdvUeHbftfEYj8+shWV+xGV1tvQJhxhmIq/+ifgd1W5A/gPGmhSBrpAETyNVZVG7yLFAYc
 TJrdK1WHJfYuV0uPyTjfRHACalgRAwUc=
X-Received: by 2002:a17:90b:388c:b0:3ac:e6a:1b2b with SMTP id
 98e67ed59e1d1-3b41c5585femr39069553a91.0.1796150261941; 
 Tue, 01 Dec 2026 10:37:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f17040cc30sm7805165ad.16.2026.12.01.10.37.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:37:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:37:40 +0000
Subject: [PATCH 2/4] hw/i386/kvm/i8259: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-i386-kvm-resettable-v1-2-533d6089e8e9@gmail.com>
References: <20261201-i386-kvm-resettable-v1-0-533d6089e8e9@gmail.com>
In-Reply-To: <20261201-i386-kvm-resettable-v1-0-533d6089e8e9@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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
kvm_i8259_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/kvm/i8259.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/kvm/i8259.c b/hw/i386/kvm/i8259.c
index bf5ae33..6cadf2c 100644
--- a/hw/i386/kvm/i8259.c
+++ b/hw/i386/kvm/i8259.c
@@ -132,9 +132,9 @@ static bool kvm_i8259_pic_get_statistics(InterruptStatsProvider *obj,
     return true;
 }
 
-static void kvm_i8259_reset(DeviceState *dev)
+static void kvm_i8259_reset_hold(Object *obj, ResetType type)
 {
-    I8259CommonState *cs = I8259_COMMON(dev);
+    I8259CommonState *cs = I8259_COMMON(obj);
 
     cs->elcr = 0;
     i8259_common_reset(cs);
@@ -187,8 +187,9 @@ static void kvm_i8259_class_init(ObjectClass *klass, const void *data)
     KVMI8259Class *kpc = KVM_I8259_CLASS(klass);
     I8259CommonClass *k = I8259_COMMON_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, kvm_i8259_reset);
+    rc->phases.hold = kvm_i8259_reset_hold;
     device_class_set_parent_realize(dc, kvm_i8259_realize,
                                     &kpc->parent_realize);
     k->pre_save   = kvm_i8259_get;

-- 
2.53.0


