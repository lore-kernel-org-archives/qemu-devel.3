Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F1F606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BNSIs4T2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKG4-0006nt-Hd; Thu, 17 Dec 2026 17:47:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAw-0001q4-SW
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:21 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAr-0000gT-7G
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:07 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-ce3ef8368d2so32237a12.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543481; x=1798148281; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
 b=BNSIs4T26os+lor1DnMmqzsDO6tzgv6Jbv1SDc/8cP3NZ+Lq22PJk3DFiiXNTnacg+
 sZjyYF56/1gecRzMtoLypTKRu+8XoHP37gNBBn/nKr2ZSbV3S+bfYIV3DJw6b5b143ew
 dTkXpd5fjHmqcCLnmuzPjJXmNDnHZk5w6qyE4PP+4m7B7VMNHsCtWwKbLTpLEpeJCDG9
 mChy9+ji8hWOp8NbW7nkDWf/OPQLIGUUzp9At/O3rs1E9qXrsiWZQcOFUJfReqbCwCpI
 b3lxCZ5qr/UQBXlQJy11BTzsU7EXZ+6nkQ7vNnm99WwULipTyYpu7T49WdsWJXUBte5s
 2Qog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543481; x=1798148281;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
 b=sA2RkBO830a0HLATlZanzvTYKwsc1JzRCasmTYge/IHvcuREF6EGlOwZL/HOTJHWD1
 9GKT2CRtZVJThMDUj7tOlCudv1j5aBpny4VPrKatdMeOAw+WbG6E70UvGuT4hlOI1U4u
 bIiWB6xlZwpUvG5g5w5jW9qRqyqSNBzLUme+/6Iony6FgDFh2pWcZg/ObZvLSHGU1/HW
 AYAMAkJ1Z0j0d6nEqGIiI1dXihhYj0tlSVw0mWzD2utCokDLgkOsHubGhPrM4mQ+SFVf
 GCaLei5fMAwZaD4suxwGcE/4wtDy9g7SDC4PIrNqUfPhw9O1bSwr4QJUbpHCYvyfyweA
 ooQg==
X-Gm-Message-State: AB4q+uHfIn7m8Sl+aP25aa5T5VoN4h6ZqAX1Xo6C0071FwwkB0RtK14z
 vOVghIC97i068tmopPsEuxkjAxNEK9RGorGi+PDQURQcOmWWsg5KFLJQaBs0Rb2M+ps=
X-Gm-Gg: AZFdTZcApJNaWzVM56/zCNPymTeypaHJsWK09fOqQfbIXrsGstK+/DrKMHAqdk6l5/p
 oGoAjus/sIJVbTupnmw54v/0A/13yWKvzyR0HVFZ0cR9RNxYHwd3N02DoRkcDS5dLt6L+mJvKfS
 PRaiS/Ai/fwHAFqsfhDExeWVNI752GW/ckx2oaUPrOUXFWf9u383Bql2P2USFUkWqYwc0QBpPRo
 VLwR8YW4akh8bS2IHdqGF/8zxGG67+innpKdq22zadNhURZO6hCZ0WPKG6QkpyFIEvnvcA/E1L+
 LQvorJ1LkmC/tnsELxgVZ0Yd295zuHarZ/b7YAd9MJ5kWEpBxvzEOzx1gQZP8xGjyZE/BOsHo7l
 ALKX3JqpRj/b9mno1OtlfwvL1FxGo0/vV88MVDgmPELfI2Jycc1leqR4i99mlmkmce8MNKMNipc
 OdsuLjxSmhvMrJds+yN81MQMpLFUNsyVyyEX3T2TTdxAG4EEJdR2UwP9UQKA3gq3DSYrYDo95Im
 P+yoh3lrHKfv+WzVDfxnoTjyqeBwPNdbZoiGmDb5C3MHXrgDdnSYZWKNnGOvVGZaMEdsPXmzXnA
 AqQLqRxa5yegXOWtwPThMwIgs0c8E+9tPzpXAoFGnkjab5FB5VyN0DMCJrbapYy8nHrfj9Z+Yw8
 E
X-Received: by 2002:a17:90b:2f07:b0:3a0:e568:ed63 with SMTP id
 98e67ed59e1d1-3b9700071a7mr1563323a91.8.1797543480940; 
 Thu, 17 Dec 2026 13:38:00 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.37.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:00 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 01/24] [NOT-FOR-MERGE] linux-headers: Add RME related
 definitions
Date: Thu, 17 Dec 2026 15:37:34 -0600
Message-ID: <20261217213757.2945959-2-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pg1-x529.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

This is a temporary patch intended for testing purposes only. It provides
definitions related to supporting Realms by the QEMU-VMM.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 linux-headers/linux/kvm.h | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/linux-headers/linux/kvm.h b/linux-headers/linux/kvm.h
index 7850bd464222..686c199e2558 100644
--- a/linux-headers/linux/kvm.h
+++ b/linux-headers/linux/kvm.h
@@ -689,14 +689,19 @@ struct kvm_enable_cap {
  * address size for the VM. Bits[7-0] are reserved for the guest
  * PA size shift (i.e, log2(PA_Size)). For backward compatibility,
  * value 0 implies the default IPA size, 40bits.
+ *
+ * Bits[30-31] are reserved for the VM type
  */
 #define KVM_VM_TYPE_ARM_IPA_SIZE_MASK	0xffULL
 #define KVM_VM_TYPE_ARM_IPA_SIZE(x)		\
 	((x) & KVM_VM_TYPE_ARM_IPA_SIZE_MASK)
 
+#define KVM_VM_TYPE_ARM_NORMAL		0
+#define KVM_VM_TYPE_ARM_REALM		(1UL << 30)
 #define KVM_VM_TYPE_ARM_PROTECTED	(1UL << 31)
 #define KVM_VM_TYPE_ARM_MASK		(KVM_VM_TYPE_ARM_IPA_SIZE_MASK | \
-					 KVM_VM_TYPE_ARM_PROTECTED)
+					 KVM_VM_TYPE_ARM_PROTECTED | \
+					 KVM_VM_TYPE_ARM_REALM)
 
 /*
  * ioctls for /dev/kvm fds:
@@ -988,6 +993,7 @@ struct kvm_enable_cap {
 #define KVM_CAP_S390_HPAGE_2G 249
 #define KVM_CAP_PPC_COMPAT_CAPS 250
 #define KVM_CAP_GUEST_MEMFD_MEMORY_ATTRIBUTES 252
+#define KVM_CAP_ARM_RMI 253
 
 struct kvm_irq_routing_irqchip {
 	__u32 irqchip;
@@ -1674,4 +1680,14 @@ struct kvm_pre_fault_memory {
 	__u64 padding[5];
 };
 
+#define KVM_ARM_RMI_POPULATE	  _IOWR(KVMIO, 0xd7, struct kvm_arm_rmi_populate)
+#define KVM_ARM_RMI_POPULATE_FLAGS_MEASURE     (1 << 0)
+struct kvm_arm_rmi_populate {
+	__u64 base;
+	__u64 size;
+	__u64 source_uaddr;
+	__u32 flags;
+	__u32 reserved;
+};
+
 #endif /* __LINUX_KVM_H */
-- 
2.53.0


