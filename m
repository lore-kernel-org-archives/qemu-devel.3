Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC461606A335
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dXBEK0d1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO5z-0005NR-3A; Wed, 09 Dec 2026 15:16:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5i-0005G6-I0
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:46 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5f-0001fo-Mv
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:41 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso11969445ad.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847397; x=1797452197; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QabwaZ3QztE12fUnRQUDmJLjH3Q7qN4pzyHF5b0I4hg=;
 b=dXBEK0d1GqnBBwc0PVTC2LNd2KD1F2H7ZyjAu+8VjPOTMRrDqO2PM0Co4h/qiK6w0h
 r6Amwx+6YBABhL0rFnJygBWDcXDRSDSGTBjl+RRi6z3Jd4whkDd9ErOEslwcwvIrnU0T
 qVOELAU9aLhhsJFZzuohCe61XwCoao8Cs1RS5ZFXAvt0rT2ZLH77P828nHhtek7xqMQB
 gkZGetltsiCXpGOo0Kmeq71x2Zf4Hm/Cy03CU8i8z4o0L4khp1dScuUvypRGgK6IhTGo
 KoSQ3ze459jK979rHFCkoyRFPPXGYiEG0V5gUkH8CpO7o1wEAjel01Pg8thpCUdj5OoA
 2G0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847397; x=1797452197;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QabwaZ3QztE12fUnRQUDmJLjH3Q7qN4pzyHF5b0I4hg=;
 b=2p+oVnCv4lG9NvBz+fkf6jOJT9Y8k7NGZ9FZMpPkNHa7TUGUU88L+22WZQtobgxFvd
 oVQp7bsOKFgzByaot0sG5N7BARxqRruoTQvsUbGdhlA+xK7YLMboNqpxXKR+qsoE8vOb
 5HpuHzPSItenoTpviRMWQyGy1Go1+hX+w3sB4rHfDfteHOGFxTsqWDcrBIr/waXh/eoV
 RcJpX6vJFxIDkFmXVHiuxhXIfwvQ+Uq5pNjl1yDiQrFDVS/V9jTyGmynfrmH5cHNTVFh
 f/RhuJdcalHTOIttuA8wPydphZFl9FKf7G3gSrNsk2ZWKVQeI+AXbW1YV0Rt3ZW3gR0U
 mS8Q==
X-Gm-Message-State: AB4q+uGNOlrKUAvYIoz96dthlifCN5hbQ2xCbK9zWTClmpS+luzqR4Gd
 U62XT4N2wYQCp32Jy4xQy01GFhOuDh0DBWraIechAM8zPebuD2t7Krgfe7kM3e9wodI=
X-Gm-Gg: AZFdTZdTe1HcYo37lTEghE64EIjPrNm1kH93ZU0ksGzsLXx1P5Nh8b2S9LgvsPSei7l
 FpYQWz2KNbHZz8CCKq6FaixRaUffE4zo95Q+NlJEI3hwYtT1Pg1AtdooenYV68jILEFWysDaJFw
 mHAwWZVpVVPbf7uw3QGb8s74l5Vklmo3sXNUHeAALI7XvTdb/y1a8ctuqUfwd1C+iRVayMvZi0I
 du9V2rZOlnNg8E4Bzp64jjt9fZh3eyqchzp+PLQbypg/QJe4GfS2b6Ijq0HjRXJhA0ON1tQcC5I
 ubwDLQgXiwKcb87H+PzcXhfd08W19Zfd01RFx0bUtdoCMpXySp+EdcySRosEagj6dy/VHmAvQXo
 dH39VQLhsKWSwwHp1wfRhPNl2h+WHX8ObDZYsEM0SzhDnnO85vXQwMHkG0J+ecaqRqc8se2Zgtd
 wyFsjAwe+Z/67dhRDBl7W999tFoQp3cDiSluhbEQwYjRASFXegdy7GjSnsLvw6cZ6ofIpmh8y6n
 Vlr2VyH3bnokzjod6DZGdiU+DfU9+ZLoVIKB4CPEJkvdRTIjYJKRJL7cY//+L0inq6rJlorrYKj
 j7vRHsjHi0AYujZIA943SRl/QY3CYQN6VM6S+Ebip7kFg/pM23x22Zz/
X-Received: by 2002:a17:902:f550:b0:2dd:ad74:ac1d with SMTP id
 d9443c01a7336-2f42c41a878mr41256525ad.24.1796847397191; 
 Wed, 09 Dec 2026 12:16:37 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:36 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 05/24] target/arm/kvm-rme: Initialize vCPU
Date: Wed,  9 Dec 2026 14:16:08 -0600
Message-ID: <20261209201627.358877-6-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The target code calls kvm_arm_vcpu_init() to mark the vCPU as part of a
Realm. For a Realm vCPU, only x0-x7 can be set at runtime. Before boot,
the PC can also be set, and is ignored at runtime. KVM also accepts a
few system register changes during initial configuration, as returned by
KVM_GET_REG_LIST.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 52 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 5f40b665cb7d..941951a9bc05 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -2257,6 +2257,29 @@ static int kvm_arch_put_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
+static int kvm_arm_rme_put_core_regs(CPUState *cs, Error **errp)
+{
+    int i, ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+    CPUARMState *env = &cpu->env;
+
+    /* The RME ABI only allows us to set 8 GPRs and the PC */
+    for (i = 0; i < 8; i++) {
+        ret = kvm_set_one_reg(cs, AARCH64_CORE_REG(regs.regs[i]),
+                              &env->xregs[i]);
+        if (ret) {
+            return ret;
+        }
+    }
+
+    ret = kvm_set_one_reg(cs, AARCH64_CORE_REG(regs.pc), &env->pc);
+    if (ret) {
+        return ret;
+    }
+
+    return 0;
+}
+
 static int kvm_arm_put_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
@@ -2368,7 +2391,11 @@ int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
     int ret;
     ARMCPU *cpu = ARM_CPU(cs);
 
-    ret = kvm_arm_put_core_regs(cs, errp);
+    if (MACHINE(qdev_get_machine())->cgs) {
+        ret = kvm_arm_rme_put_core_regs(cs, errp);
+    } else {
+        ret = kvm_arm_put_core_regs(cs, errp);
+    }
     if (ret) {
         return ret;
     }
@@ -2455,6 +2482,23 @@ static int kvm_arch_get_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
+static int kvm_arm_rme_get_core_regs(CPUState *cs, Error **errp)
+{
+    int i, ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+    CPUARMState *env = &cpu->env;
+
+    for (i = 0; i < 8; i++) {
+        ret = kvm_get_one_reg(cs, AARCH64_CORE_REG(regs.regs[i]),
+                              &env->xregs[i]);
+        if (ret) {
+            return ret;
+        }
+    }
+
+    return 0;
+}
+
 static int kvm_arm_get_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
@@ -2566,7 +2610,11 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     int ret;
     ARMCPU *cpu = ARM_CPU(cs);
 
-    ret = kvm_arm_get_core_regs(cs, errp);
+    if (MACHINE(qdev_get_machine())->cgs) {
+        ret = kvm_arm_rme_get_core_regs(cs, errp);
+    } else {
+        ret = kvm_arm_get_core_regs(cs, errp);
+    }
     if (ret) {
         return ret;
     }
-- 
2.53.0


