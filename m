Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AFA606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GGAmJN/Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKNR-0007c5-W2; Thu, 17 Dec 2026 17:55:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBL-00023d-31
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:47 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBB-0004IB-HX
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:28 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-ce1b9b956ecso668435a12.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543504; x=1798148304; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pY5k7ErzrLhWc7DrlvPmnTdv9Z+DNth1jDcgKtmksZ8=;
 b=GGAmJN/Quhtmq77r/ZirSfC5/JGnmHBTHVULwDeMxc5xoKm7pChvRhLdrw3y8lvAGE
 bVtfB1RevMCMjYGVkYhS2rHG/45+WBZQixIOs5tZhLBdPhlgzzvctdrpHwwI+0ji1LKZ
 DP18dleAdmccki+4TQ+PBQmW1VQo0CA7Go8X5XsC2GtimlH8nDTiUc67cGObjHfVqP2l
 aBkJMdg/GYRRzW/GxTuTF5n+CpxlwHOeWlC558n4vIDNY9kd6+U8+0xxkURTmeLuYPki
 a9eKIcApQq8eSALh0ErvLcJpsxt4fTd0hM2oaHaBwVXhhqKZhvaHB6+2ieaEyI+MAg6t
 Kn+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543504; x=1798148304;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pY5k7ErzrLhWc7DrlvPmnTdv9Z+DNth1jDcgKtmksZ8=;
 b=rlxlzH+LNhwyd02KLKKIPZbDqsysbMQHqHFQEErhXtKrRAxUpfDXAsm9olaD7yXuFD
 VPveWtKn38IfgcxBpsE9KKY5NIPPjuuvvigPVddw8VllIrvUy9s8HmXbFfjKRy/j0lMH
 tDfa1S+QJN9ZMJpzZXck3oa1VNN4KvDc6YqGtnJ5km/6iS6igZn3fBx4NcqxBfxwAYbo
 s1L5kqQqPU6TsRT2Jw4jZNVkA/KhL7r2P76mNYgudAS6p91LgQwvrkeUzBzBL+U+jBG1
 NG8RufSD2T7eTHrt4F6rPp99nojtDgPBQZ1eWWaU7SYUwn08vSpfjOm+46i/Kn0BBbJ6
 Mnfw==
X-Gm-Message-State: AB4q+uF0gcKVuf74/wr/MhKQKTA0TO4isKjFyeJno2wZ/GAsV6vIWzmq
 eeBg4aqubXhC5wwU2tKMvUrsUOMBCuWFSstSFHHHP9XkNkVwWBNzM+Jl8Q2rY+vbz2Y=
X-Gm-Gg: AZFdTZc//Hs4Q7OeF9HXJEoDL1YtCzFkcnOgl5L0xKYdhZlzacWNRYSSdlPt1EmcTOG
 xgFoVvst8jPEj66tNmsuj2WXliKCAKJM7GzVWaIls82M/tSfCLPwNWueZIgEXgMNCAVUIngeSm1
 nLiO1yyuosu8gls5W44GsRH7Pk6SNoSasWocXR6Je6gGgNiPkPam+FQhegpy2HA/atjvw+rpEKC
 kY7GIo4E39ru7DCX10cpT4Gz9Ph4wd4j6xC3Vrb/3nKyv/0Lmw4cTibykx0lVyonqSAouFVznH0
 zjIHMGyxrMfTHRaBFTORjvkvQE1cLXzciXXlw15vQmntiZhM9hMg9w93vlVVFw0kRxZopKePBDU
 CaWOd0J3j/9a69Zaz2F98T0hYRbAEjs/24ugkI3O1k+hfWaDJ5cPIeRuTwzJabY5VLFHx8vJaJq
 WeAk5XMxVG0wjKa/G72rKU21I4HV9rk2omXFxGePJ6M/7hBFgw28kO4p98uBjc5qsc04x8Vgqxi
 HNKo6yQx7jvOqYYKKGg59Pl+BkLKUFEJ6KZUsGx65LNB+sfguO4AoZfQ0cJxC+Pcn5TfOmJXs5o
 TVAGHWymyq/ehbpBi0YVD//S1CsdCFhZzE41Pz80smYiRN1k9Twpl+UWbvF9qPdFschAPR5fm69
 /
X-Received: by 2002:a17:90b:1dcb:b0:3ad:d4aa:8559 with SMTP id
 98e67ed59e1d1-3b9701cebbbmr1992915a91.17.1797543503937; 
 Thu, 17 Dec 2026 13:38:23 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:23 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 14/24] target/arm/cpu: Don't adjust virtual counter for
 Realms
Date: Thu, 17 Dec 2026 15:37:47 -0600
Message-ID: <20261217213757.2945959-15-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pg1-x52f.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When working with Realms, setting the virtual counter register
KVM_REG_ARM_TIMER_CNT is not allowed by the kernel, someting that
results in the Realm aborting as prescribed by function
kvm_arm_put_virtual_time().

As such, automatically set cpu->kvm_adjvtime to false when working
with a Realm and prevent command line argument "kvm-no-adjvtime" from
modifying the configuration.

Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 572d0e294b1c..a617222892b2 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -584,7 +584,23 @@ static bool kvm_no_adjvtime_get(Object *obj, Error **errp)
 
 static void kvm_no_adjvtime_set(Object *obj, bool value, Error **errp)
 {
-    ARM_CPU(obj)->kvm_adjvtime = !value;
+    MachineState *ms = MACHINE(qdev_get_machine());
+
+    if (!ms->cgs) {
+        ARM_CPU(obj)->kvm_adjvtime = !value;
+        return;
+    }
+
+    /*
+     * Management of KVM_REG_ARM_TIMER_CNT is done by the RMM, no need
+     * to take care of it.
+     */
+    if (!value) {
+        error_report("Adjustement of the virtual counter is incompatible "
+                     "with '--object rme-guest', skipping configuration.");
+    }
+
+    return;
 }
 
 static bool kvm_steal_time_get(Object *obj, Error **errp)
@@ -622,11 +638,16 @@ static void kvm_set_psci_version(Object *obj, const char *value, Error **errp)
 /* KVM VCPU properties should be prefixed with "kvm-". */
 void kvm_arm_add_vcpu_properties(ARMCPU *cpu)
 {
+    MachineState *ms = MACHINE(qdev_get_machine());
     CPUARMState *env = &cpu->env;
     Object *obj = OBJECT(cpu);
 
     if (arm_feature(env, ARM_FEATURE_GENERIC_TIMER)) {
-        cpu->kvm_adjvtime = true;
+        /*
+         * Management of KVM_REG_ARM_TIMER_CNT is done by the RMM when
+         * a Realm is instantiated, no need to take care of it.
+         */
+        cpu->kvm_adjvtime = ms->cgs ? false : true;
         object_property_add_bool(obj, "kvm-no-adjvtime", kvm_no_adjvtime_get,
                                  kvm_no_adjvtime_set);
         object_property_set_description(obj, "kvm-no-adjvtime",
-- 
2.53.0


