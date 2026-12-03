Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68FC606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=in96UAnd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAMQ-0001c6-1n; Thu, 03 Dec 2026 12:12:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.auger@redhat.com>)
 id 1xZALI-0008GJ-Ok
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:11:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.auger@redhat.com>)
 id 1xZALH-0006kJ-3j
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:11:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796317895;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cQjdgOaskLiv6d7GSC/sNErKAkLnFuOyQO2cMWcmHTE=;
 b=in96UAndn6VcYcV59OYXX4cRZV6SFfTOpxYoZPRf8xcF0MMIlYJ51hQckvOKJjK46q6++E
 ax8VCIo7R7xoicBiVZANiIdg9fw4YHo0M3Tt0+ljxt05pmcHevBTzmUq62kY4gvyjEb2K7
 zXyY0xdCORZd52CvNVNoV6Ntr68r6gw=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-648-s3L-p5nZMum9nfNvwPz7bA-1; Thu,
 3 Dec 2026 17:11:29 +0000
X-MC-Unique: s3L-p5nZMum9nfNvwPz7bA-1
X-Mimecast-MFC-AGG-ID: s3L-p5nZMum9nfNvwPz7bA_1796317886
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7460A18BE389; Thu,  3 Dec 2026 17:11:26 +0000 (UTC)
Received: from eauger-thinkpadp1gen8.rmtfr.csb
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3C39D1955F7A; Thu,  3 Dec 2026 17:11:23 +0000 (UTC)
From: Eric Auger <eric.auger@redhat.com>
To: eric.auger.pro@gmail.com, eric.auger@redhat.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, shaju.abraham@nutanix.com,
 khushit.shah@nutanix.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, skolothumtho@nvidia.com, philmd@oss.qualcomm.com
Cc: armbru@redhat.com,
	mbawa@redhat.com,
	cohuck@redhat.com
Subject: [PATCH v11 13/20] target/arm/kvm: Introduce kvm_arm_set_idreg_field
 helper
Date: Thu,  3 Dec 2026 18:09:02 +0100
Message-ID: <20261203171020.2594683-14-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-1-eric.auger@redhat.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=eric.auger@redhat.com; helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce kvm_arm_set_idreg_field() helper that allows
to read an ID register value from a vcpu fd, override a
given field value and write the new register value back in
the guest vcpu. It eventually returns the field value read
after the override, which may be different from the one we
attempted to write.

The helper is not used yet, hence the G_GNUC_UNUSED marker.
It will be used in subsequent patch to apply a new field
value set through SYSREG property.

Signed-off-by: Eric Auger <eric.auger@redhat.com>

---

v10 -> v11:
- renamed the helper
- take an ARMCPU handle instead of fd and also return the appliedfv
---
 target/arm/kvm.c        | 54 +++++++++++++++++++++++++++++++++++++++++
 target/arm/trace-events |  1 +
 2 files changed, 55 insertions(+)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 762c384cce..c84b304e03 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1259,6 +1259,60 @@ bool kvm_arm_cpu_post_load(ARMCPU *cpu)
     return true;
 }
 
+static int G_GNUC_UNUSED
+kvm_arm_set_idreg_field(ARMCPU *cpu, ARM64SysRegField *field,
+                        uint64_t newfv, uint64_t *appliedfv, Error **errp)
+{
+    uint64_t current, currentfv, value;
+    struct kvm_one_reg kvm_reg;
+    int index = field->index;
+    int length = field->length;
+    int lower = field->shift;
+    int fd = CPU(cpu)->kvm_fd;
+    ARM64SysReg *reg;
+    uint64_t kvm_idx;
+    int ret;
+
+    reg = &arm64_id_regs[index];
+
+    kvm_idx = idregs_sysreg_to_kvm_reg(id_register_sysreg[index]);
+
+    ret = read_sys_reg64(fd, &current, kvm_idx);
+    if (ret) {
+        error_setg(errp, "failed to read %s current value", reg->name);
+        return ret;
+    }
+    currentfv = extract64(current, lower, length);
+
+    if (currentfv != newfv) {
+        value = deposit64(current, lower, length, newfv);
+        kvm_reg.id = kvm_idx;
+        kvm_reg.addr = (uintptr_t)&value;
+
+        ret = ioctl(fd, KVM_SET_ONE_REG, &kvm_reg);
+        if (ret) {
+            error_setg(errp,
+                       "ID register field %s.%s: fail to apply new value=0x%"
+                       PRIx64" (current is 0x%"PRIx64"): %m",
+                       reg->name, field->name, newfv, currentfv);
+
+            return ret;
+        }
+    }
+
+    /* read again to get the applied value */
+    ret = read_sys_reg64(fd, &current, kvm_idx);
+    if (ret) {
+        error_setg(errp, "failed to read %s applied value", reg->name);
+        return ret;
+    }
+    *appliedfv = extract64(current, lower, length);
+
+    trace_kvm_arm_set_idreg_field(reg->name, field->name,
+                                  currentfv, newfv, *appliedfv);
+    return 0;
+}
+
 void kvm_arm_reset_vcpu(ARMCPU *cpu)
 {
     int ret;
diff --git a/target/arm/trace-events b/target/arm/trace-events
index ddc79eb666..fce80175e3 100644
--- a/target/arm/trace-events
+++ b/target/arm/trace-events
@@ -14,6 +14,7 @@ arm_gt_update_irq(int timer, int irqstate) "gt_update_irq: timer %d irqstate %d"
 # kvm.c
 kvm_arm_fixup_msi_route(uint64_t iova, uint64_t gpa) "MSI iova = 0x%"PRIx64" is translated into 0x%"PRIx64
 get_host_cpu_idregs(const char *name, uint64_t value) "scratch vcpu host value for %s is 0x%"PRIx64
+kvm_arm_set_idreg_field(const char *reg_name, const char *field_name, uint64_t currentfv, uint64_t newfv, uint64_t appliedfv) "%s.%s current=0x%"PRIx64" new=0x%"PRIx64" applied=0x%"PRIx64
 
 # cpu.c
 arm_cpu_reset(uint64_t mp_aff) "cpu %" PRIu64
-- 
2.56.1


