Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC16606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iQ91erk0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKLF-0001dp-Nf; Thu, 17 Dec 2026 17:52:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB7-0001uR-7v
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:31 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB3-0001v8-CB
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:20 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so938404a91.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543489; x=1798148289; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
 b=iQ91erk0qbfV3D/1XF9wvImfxEU1PROxlmhk5sD3MFbqacF0g16ZdLn/vwNMxT/1r0
 R42XV9H+t38KVtV9ocEQxwTWfCGB9X9esz9Bj/cVQTSfIng0VMRavhytSCAodq5zYfJt
 SZA9/fghy0ze0nR9YXLxOVds5oLVP5mIOU3jW+5KDf6NQg6IodhI7aU2uNB4xU1oS20I
 UAKSPldvjpn0sAwubIEEStQX0BSP2Ueo7dx0qpy8BOCyDPDTP/T3ltECknLuAZxFJt+V
 /q4Ik2mhqa3zX7wXAKfrj1xoisMa9djjOtvQw6N+tR0F7wIv8H837Dd9Is0wo5M7LrpE
 w70Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543489; x=1798148289;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
 b=HXYlzQh14HQLO/0nQYsUbr5sOlOqSYw0ZZmZCi2XyTqbOrnlnoNG4sr4303xqJGKCh
 qU66aNoO9d44KdVKwf++RJ3buIwM9Jws/OUhwrefwsUksHoCkVdS8NtyV56k9pBXScXW
 LK+vQ8K3diM2S+1NcsHF7SmMaffNp/dtpanAKMB9YSyLSD3BgVJ55JW2llwbRjB7J2LX
 Z9QKKeSLACDF+u3HgRpYDykjvLwUEXeGWDkwxxG5Ima/yPAoaDGm8Gzsie6qotEUHSkE
 MoXpjAGX8B6V6nCzjyh5icJw0/iJN+1m5dmQ4NE6wPig3YY8UeGnV79HGNtaygDvaVgh
 XA4g==
X-Gm-Message-State: AB4q+uGW4Rv3/DolKE+ZTFeguiSyf4Wmp4Ul1WscGNDMaQhs7SMu3oSw
 xzjXa+Nt0kcJy94T13K4xgqv27YhyZzTwepO37iayziUVYEVQ6AWXaxyuDbuY8wudV4=
X-Gm-Gg: AZFdTZed7ywF1zZpUVlH/V9d87UyPp2/45pLgvsHuSSNGfr2L2W28WjIFC/78DZRXvG
 z0s1/8cSoL+Y5O31S1wv2itzKz2Pc2RtrVMMNenDiD0erUh8EyQB8I3gu2qqvH2jb1Xy90XN1jA
 /FuCQ8uRFGlIcs5motqfk9/NA+TSQtwjyNYSsZiS3ZSzBxsdDZ9wXj2gsrb/E9WdB2tfGeODirp
 hkQXj6E9AFPkQJiZWJrfXREiSH3S/Kv+D4lN7GcW1Swig2hq1mnIgUDU5eP4F7Z3fZwGDPTGIuP
 0loHbb1QwA189HaH3izbOFdZRoYx25Pg8l+nIyG7FISV7WmZNu7BdN8gEeVRagZuwIl+Mu+1wew
 6XZA6De73kdlm8CAbldUoIkvQTGKMgAaFagBm3CarrFt2J43eGVPJC+i6QfYZSCWTmIsKxtJQt6
 0rTxHJD8rWADSZZ7Ynivv/KcIFySepjnkAq0yD+zkwuyyfWVyrb3qK4rHgFzBeQPF6LHoCESZNh
 mCafHCG8fo0tBWK6X+LZUK9MCZvC8wSWU8YNmdf/X9CZK1dF/jnmiIADnrxpAxjA2Qk3uEStwaE
 P0gSFZtFZOFSpjBRVy0u9KyuZLWmN4eeSLvqdSoGwqJ5SdeywCdm8PyIaolX2WJdB0GgSFljifH
 8
X-Received: by 2002:a17:90a:e70c:b0:3b1:bd6d:fcc2 with SMTP id
 98e67ed59e1d1-3b9701ad360mr1683957a91.40.1797543488982; 
 Thu, 17 Dec 2026 13:38:08 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:08 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 06/24] target/arm/kvm: Create scratch Realm VM when
 requested
Date: Thu, 17 Dec 2026 15:37:39 -0600
Message-ID: <20261217213757.2945959-7-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pj1-x1030.google.com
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

When a Realm is requested, create a scratch Realm VM by setting bit 30
of the argument given to the KVM_CREATE_VM ioctl().  Bit 7-0 are reserved
for the guest PA size.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 941951a9bc05..63a3e78efd53 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -110,6 +110,8 @@ bool kvm_arm_create_scratch_host_vcpu(int *fdarray,
                                       struct kvm_vcpu_init *init, Error **errp)
 {
     int ret = 0, kvmfd = -1, vmfd = -1, cpufd = -1;
+    MachineState *ms = MACHINE(qdev_get_machine());
+    int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size;
 
     kvmfd = qemu_open_old("/dev/kvm", O_RDWR);
@@ -122,7 +124,7 @@ bool kvm_arm_create_scratch_host_vcpu(int *fdarray,
         max_vm_pa_size = 0;
     }
     do {
-        vmfd = ioctl(kvmfd, KVM_CREATE_VM, max_vm_pa_size);
+        vmfd = ioctl(kvmfd, KVM_CREATE_VM, max_vm_pa_size | vm_type);
     } while (vmfd == -1 && errno == EINTR);
     if (vmfd < 0) {
         error_setg_errno(errp, errno, "Failed to create the scratch VM");
-- 
2.53.0


