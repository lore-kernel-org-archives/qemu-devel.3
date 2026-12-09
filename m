Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A87606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BiTEISGO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO6b-0005hd-CH; Wed, 09 Dec 2026 15:17:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5u-0005KG-GN
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:54 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5r-0001jZ-Qx
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:54 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so9932535ad.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847410; x=1797452210; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UlcZohw+mOCF48OuQpLKGjUrUqfIofsmYZvgLPiU6cw=;
 b=BiTEISGOyqgTfRlh0aLfe+TZxgLMuqu4slgIktYwmJ4jo67s5SNyyVCybuYrX+A+ui
 qVuCoaemfIykt+QtBl3y3FANUhE2/MTCi0TfOcfSDn6wUqRLJT0qa1R1NlhRuO6+zWpH
 btTIsYw72Lh5AzSr9KzNR/kb0hY2ZWBLcUaz2inCiLGQV+8noOjLDqBvf92LZg+X2FfX
 x5cSlMN0TEEgSglBvN9dNeSbloGPK0nquoP096Gt+QbnARKM7oIGzDdAtY/pcmWdRzVO
 ES8R9W32QGlyjK8CDZip9odPilGVNnbJbb27vzlSgBTZU6P8xRMP69flEFahTQ5f9IAO
 DueA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847410; x=1797452210;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UlcZohw+mOCF48OuQpLKGjUrUqfIofsmYZvgLPiU6cw=;
 b=FWVoIR0P9Isagrh5CGwbi5ajLAKIuy+IyncFF+i3Jut2nT4S1aUKcrWnDkm0CGqz6B
 IYTlAjIQIa6dLoeNt8sQC9Aw7GXkzHN8QPtIdxWq4//xFB8ogb3tZwxRFCXDDtD+/rk1
 V9x90cXtC7cFPGesxi36T6b5DPB/jHsATZM7mkOnOLwhog+uHb7Id01FEt0X2h7Hn/fP
 uKt4m/lQ6InfFd6susbjHq3ZHTVOGMgzVofNacxJK+FKfdJdi2HhRIcyzeCngdJYLzoH
 yVuuNO/MH8cmB+pCbKQrLH4hET23mDu5aKZr1fjfWkk8LfkR0xnH/RKeCXA4tVqsmS2u
 wLRg==
X-Gm-Message-State: AB4q+uF6hd7UwDo9KxKYb6j4THpvhUm3rjaApmlyvCaNndsFEYt7T1Ra
 /gG3kNBkW3CfIg4o06Q3PMCk2mGY/yE6P8n7miGvbshJBqqUx+DUx2soy15NRPqaRZE=
X-Gm-Gg: AZFdTZcVJabRbStac02kBsg+RQ7jOwTm5fGLhP85p/PCwUF6ofj7JrzyXIfYP6OnOrK
 fq9LqoRQ9Ebpx1KZJmCvjkt0VHIJKNA+n0vSLunVW+DPz9mfWD1vToz5CJoXE//JP5sgt50AkCF
 jqNqbKizsjqVfm/h2Us/cyNJB0zXdnLFdbjxDJL2CMPA+Ua1SawJKjWq3G83CS+HdpbhGmf+EtL
 r6SQMFw80dsKVT9lXpGVZ7jHJuZXCchY3JzXbY+0mLiPOUoYKPGLsAzFkSDao4vke879dArO/YK
 T7YLBuiaNT8BSAwLiUDCaTj7PXdohg+DcAnNJtef6gj67yg0GjHTME77+F9U3XqqiTLNBHL9xjZ
 Z36mjyhmranLtkx5UQyTZKJEWPfrWcgKnsuTDliYAOrQJvF7j+dMFp9xkpCq7KfQ2moQI7KcHPM
 CV/gqeat8nibm8fvbssRcZxwaQv4hi3/cY9RlhBDGBIjL5mlkNjmq2OLrw1afFrJF/pM6guST/W
 xQ3RZoaJcAU+vVjYxlcGhwkkpD3OHbrv58OW+aHqQqOHyYTd+xgeUJjJYN5ixnNU2GzfWANjcBR
 ZAUbWd5ZOcigjR8YZqXRAXpmpulURBHp8jyHkETHCIcOQY5FcqgTSwg4k0I/cXBA7Xnb7Ez4n+d
 0
X-Received: by 2002:a17:902:d48f:b0:2f3:fd5a:8d3 with SMTP id
 d9443c01a7336-2f42c576c49mr37235445ad.67.1796847410096; 
 Wed, 09 Dec 2026 12:16:50 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:49 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 14/24] target/arm/cpu: Don't adjust virtual counter for
 Realms
Date: Wed,  9 Dec 2026 14:16:17 -0600
Message-ID: <20261209201627.358877-15-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x629.google.com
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
(KVM_REG_ARM_TIMER_CNT) is not allowed by the kernel, someting that
results in the Realm aborting as prescribed by function
kvm_arm_put_virtual_time().

As such, automatically set cpu->kvm_adjvtime to false when working
with a Realm and prevent command line argument "kvm-no-adjvtime" from
modifying the configuration.

Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 572d0e294b1c..a292e6e96f87 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -584,7 +584,22 @@ static bool kvm_no_adjvtime_get(Object *obj, Error **errp)
 
 static void kvm_no_adjvtime_set(Object *obj, bool value, Error **errp)
 {
-    ARM_CPU(obj)->kvm_adjvtime = !value;
+    MachineState *ms = MACHINE(qdev_get_machine());
+
+    if (!ms->cgs) {
+        ARM_CPU(obj)->kvm_adjvtime = !value;
+    }
+
+    /*
+     * Management of KVM_REG_ARM_TIMER_CNT is done by the RMM, no need
+     * to take care of it.
+     */
+    if (!value) {
+        error_report("Adjustement of the virtual counter is "
+                     "incompatible with '--object rme-guest', disabling.");
+    }
+
+    return;
 }
 
 static bool kvm_steal_time_get(Object *obj, Error **errp)
@@ -622,11 +637,16 @@ static void kvm_set_psci_version(Object *obj, const char *value, Error **errp)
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


