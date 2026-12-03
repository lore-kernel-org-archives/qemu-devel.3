Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B7A606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPqNEbGW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzRc-0002KF-52; Thu, 03 Dec 2026 00:33:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRW-0002Fh-Ng
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:33:18 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRT-0001rD-Bv
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:33:18 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso9623338a91.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275994; x=1796880794; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6TGCwE4nJYFab3tMRG/cFuihdciu8jghHoalZ66ml0k=;
 b=fPqNEbGWW4+3C/2c5YOoRpPAvuOwu6bUXl41HDLYVFAJlb45bu5Firqz2RvqBVXdld
 sr2fC6BZVAVxxVlA/auA209O9QUe541kPtlYrx6aKbe2ZAv81pNUBItydNVqML07srxG
 BY3150TOBBUpJyfj1QnfwRt2OAxPg5j4Km9T0WqyLmsG6v/f4jiZtbXuzuLiu6kS+AKc
 /QsZE3nKgPHz047JaETBFKmBlwJxiqwPh2uSOLJrVU/8PXBBisJ3BAWS2MAKIu7qoRAt
 h7vc26S6ldjlYTrePHju0C3KkJH1Mz/hYcgt3Gi9/bWr5IKDYfEib0G4nchoWycJ7MFN
 gYLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275994; x=1796880794;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6TGCwE4nJYFab3tMRG/cFuihdciu8jghHoalZ66ml0k=;
 b=eq5sEEFSShFxxQ4gBVWL0K8Xfi7Ei/CehTvSI3Z/oFPTyWyKlLi71dmJOv9HgFcY0I
 dWD194q3IeaqkPy43WX2sgx5rqLdx9V/+hBV5DNnN6xA7OFcXtbfVNV6pC7IYFJvExhq
 CdxDfTaU7RgxYd2d1UsLgQOYShn78sA2MFSEuNJnhI4HJVYszEY5QqzoQl8yZbijvZjB
 PKuwjHRbcEThebLwn6KmCz+ASblNHtT2o4wwalqQTNTK8CviUAKzGlIFKicQCJa374hf
 b8BsQ5EXH0RvRzaVJuoh14rsi3yJFQouTFTPLvdi7oc0U7cJK//dI7NI/obalV6aL9Ov
 h0Rw==
X-Gm-Message-State: APuU4Z+XZugVFNzYdywbOl58jng+SzdKXEz5ZtPl/QAclAJ9cwuQgTij
 2F5jZujeLXD3p6ykP+O/nv7g4OzYMEl8O9MsejXcBpSVYnbZKu3vXmy7
X-Gm-Gg: AZFdTZf/xoYFT9/qV4ik400DY3qkDNcc01GtzIZaqW6JYq1Crr+jtWAqsEdV2WVmyh9
 DYP/g8rBhkSOj7lOmUq3db9kX/ZGBM1YVULHAZzDWg7+dI20QOtEQjfiMt6YH478VT5ISJ18rkO
 PFtpkbUjRFtd/DPFhba8/CPH/KLZ0+jugQV76JrYWXpq3RITtHAivffQa/yEvYKOLwhm91oW+Qb
 34TGf+x2v3S5NbkuqqE1PQZoWgVMm+DHImPbDneOiFbG+rAsmBNm5Qx1v4Hs0UOT0pUSCbYG4ES
 w8ssw/4d7FY6Yd6FKaQhVkT3cKDw0Qhx9aMIO/zk9vOATHu5V8JytunfmATmEz38GPsMf4yP0cQ
 V+ZBy6Mcw8DcQFsPLVLzhBIMzJBQUHeisz/vye9zZ2cFgL0ZVEDXD35ig2xP4D49L2arXu/NiVN
 12YqSEcYAs5s5aYtTVdecrnoedJLtdzMD0ujTzAk+9tK/O57KMRpkK20tay9eNU7jLUV/gNsrt/
 lCrC0NDZZfw9Y2+op5RqhpsFFaqE/VxrF6vMCES1VcK7fp4SWqyxHsyDkra4lt8/7wN22sjPGQ8
 yX7chReWBKDXxWjn2ei3jGTMSE2HO2AurDYra/Dc0P1bZBS4OWC+WeQLFkcGLV8OmS0oTegLXp+
 bkcdHY9eB2o31dqYbG0DNsMEyrSG6v2Y=
X-Received: by 2002:a17:90b:1344:b0:3b5:9d6a:ff85 with SMTP id
 98e67ed59e1d1-3b59d6affefmr10838530a91.60.1796275993911; 
 Wed, 02 Dec 2026 21:33:13 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:33:08 +0000
Subject: [PATCH 2/7] hw/intc/s390_flic_kvm: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-misc-arch-v1-2-d4a494311707@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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

Convert s390_flic_kvm from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/s390_flic_kvm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/s390_flic_kvm.c b/hw/intc/s390_flic_kvm.c
index 63c6ce81d9..2e1e1ad8c4 100644
--- a/hw/intc/s390_flic_kvm.c
+++ b/hw/intc/s390_flic_kvm.c
@@ -638,9 +638,9 @@ static void kvm_s390_flic_realize(DeviceState *dev, Error **errp)
                                             KVM_HAS_DEVICE_ATTR, &test_attr);
 }
 
-static void kvm_s390_flic_reset(DeviceState *dev)
+static void kvm_s390_flic_hold_reset(Object *obj, ResetType type)
 {
-    KVMS390FLICState *flic = KVM_S390_FLIC(dev);
+    KVMS390FLICState *flic = KVM_S390_FLIC(obj);
     S390FLICState *fs = S390_FLIC_COMMON(dev);
     struct kvm_device_attr attr = {
         .group = KVM_DEV_FLIC_CLEAR_IRQS,
@@ -675,13 +675,14 @@ static void kvm_s390_flic_reset(DeviceState *dev)
 static void kvm_s390_flic_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     S390FLICStateClass *fsc = S390_FLIC_COMMON_CLASS(oc);
     KVMS390FLICStateClass *kfsc = KVM_S390_FLIC_CLASS(oc);
 
     device_class_set_parent_realize(dc, kvm_s390_flic_realize,
                                     &kfsc->parent_realize);
     dc->vmsd = &kvm_s390_flic_vmstate;
-    device_class_set_legacy_reset(dc, kvm_s390_flic_reset);
+    rc->phases.hold = kvm_s390_flic_hold_reset;
     fsc->register_io_adapter = kvm_s390_register_io_adapter;
     fsc->io_adapter_map = kvm_s390_io_adapter_map;
     fsc->add_adapter_routes = kvm_s390_add_adapter_routes;

-- 
2.53.0


