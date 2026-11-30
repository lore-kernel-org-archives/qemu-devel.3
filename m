Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2772606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g+5zx83G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1EI-0001vs-Hi; Mon, 30 Nov 2026 08:15:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EE-0001tI-Iw
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:34 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EC-0005NK-Bs
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:34 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso845869f8f.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796044531; x=1796649331; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GtSxQaqeHa6BvAChWRGXsQFxgYTkNFKAVuPrU9vQu3o=;
 b=g+5zx83G+DZGlsmNlI9JG7gx4F8o0LBTciYFiKPgOGE4rmoRFZFDxCffqWxuKnz+ty
 cqclfx3seAAVDavJ+KVgXTmJLXnazzTknoPTshAxlJbox78e5qK+0WS0YF/F0+fzSEwa
 kxWIVBCL/nG9XGZTfAt0EFWW1rHJMx3oRHAcSsNwjUvBUREBN/bBTkAdpE8vCOjmB2tq
 wQpVxz9wHYwycnMEXmrrHxbqtJ0pNYyFsp8agUBrcKeY6ulZawlrenMcGiZN9aYpmC8a
 xJTsZIafOpASxY7PvQ9iWQZPRsXuJvER6gvkZfJiJNCjoRAvRC2NugaWdAZuLuouvL1s
 1s9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044531; x=1796649331;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GtSxQaqeHa6BvAChWRGXsQFxgYTkNFKAVuPrU9vQu3o=;
 b=a+bakKdzg6aGtkkQbr0D6dDZoaY2x1SDq5jDBY75F37yw/B6IMmXiF57EmpFhRdtj7
 vDXpA3y7EGzZ4jgxeMt1crp7kojD15PKRCyvt9tmXcdxiXnOuRmI+3AtIK+miHQPFSRJ
 7cE2ckvl/Vzd4V5S7B+vsadAtelTzIaiEzK1tETDdlj/gBLIDjW7ofbHTjGyB9YiCzo1
 ckjgMJbL7amG2CPcyHbje3gKNBu1uRvxJ3rHSBYh6Coeh2vLUVeJZQ2lHlWyBmkUyTGe
 UJ1VOZ7IFExBattHN6PLDsRpErZFiKjN7hnGOtImbGMLZkRr4jL6AY/fNoxtPH/E81bn
 Hafw==
X-Gm-Message-State: APuU4Z/2PgJv0VHunZ88DUx9s/xXyrYvoaPRoqKb/z6jjAhstI187TEe
 /hUSNAwxZprfK+y9xpEYPRfBAdWWXhnErz3ScUfun41A+XQ6j399m3HvhncVm7bqykQ=
X-Gm-Gg: AZFdTZejiiQ9qKsAUBgndu8SQPsUuEq1aOCYWlC8i02361aRP4qrufz3T33jXvKaWwA
 pkEITi2fxt8oWHz9HJQqd2Tc234eh07YPu8/gQKOUKEvUmh1hR8OeQbazc9SNjmim2QgOSa5EGi
 CWlj7OTKLaWLbL1iMv8QdTtHt8bD7aASYQ6WTIHKtZ5GzU2PxdKs3GbxPyk6Cn1VwpNQkPTL+zU
 aI65kfD1z1LSpYf0tpL4c2YyuGMa1sSW69XCKOZK9iGBMdbNGXrmUp/yCZwS5F8UpDXZGTWUW0n
 0HKTkMan478u2Z08Dr4ZyKwaVucCT0DuREgQXQEqQw8MtIaa1zDfBxzoNVhy1CTGEZpLRIT3v4c
 M7uFwptTUnTFwcC+DFM3zEc96K21t3BvQ/kNLmXbywXRcER40w+UoW4ca0o6TYUbynjOqCvn12d
 oHGX3XfKQ2b8YRNd4xLjrtlTubhfz/oS8SePCQwZffuCfVfHLwcsbZBkveni9D3bLRiNCxG8/GE
 bP1OMaiXBA+ToLzgjDF8fZe3dLlR+PLNiImrt9ng7Efm1YqBF7H1juT2hLkot8kIlAI6+KWlHoC
 QK7MTDWWDnUQ5g2Kk9xConJ1EvD7
X-Received: by 2002:a05:6000:184d:b0:4b7:66fb:b15d with SMTP id
 ffacd0b85a97d-4b766fbb8b1mr41655640f8f.11.1796044530755; 
 Mon, 30 Nov 2026 05:15:30 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61f558sm66608086f8f.58.2026.11.30.05.15.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:15:29 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id B95FD5FAE4;
 Mon, 30 Nov 2026 13:15:24 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>,
 Nicholas Piggin <npiggin@gmail.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Michael Ellerman <mpe@kernel.org>,
 Portia Stephens <portias@oss.tenstorrent.com>,
 Halil Pasic <pasic@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Eric Farman <farman@linux.ibm.com>,
 Matthew Rosato <mjrosato@linux.ibm.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org (open list:Virt),
 qemu-riscv@nongnu.org (open list:RISC-V TCG CPUs),
 qemu-s390x@nongnu.org (open list:S390 Virtio-ccw)
Subject: [PULL 5/8] tests/functional: use immutable tuxboot kernel URLs
Date: Mon, 30 Nov 2026 13:15:20 +0000
Message-ID: <20261130131524.35590-6-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130131524.35590-1-alex.bennee@linaro.org>
References: <20261130131524.35590-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x435.google.com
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marc-André Lureau <marcandre.lureau@redhat.com>

tuxboot rebuilds the 6.18.54 kernel images in place, so the URLs
without a datestamp now serve content that does not match the recorded
hashes and the tuxrun tests fail to fetch their assets. Point the
x86_64, arm64 and s390 tests at the immutable 20260930 snapshots and
keep the hashes that were recorded against them, instead of implicitly
switching to the rebuilt images.

Do the same for the riscv64 6.11.9 kernel assets, which still used
non-datestamped URLs; their recorded hashes already match the 20241122
snapshot.

Fixes: 8ac1aab21fca ("tests/functional: update arm64 tuxrun images")
Fixes: 09961fafc5a0 ("tests/functional: update s390x tuxrun images")
Fixes: 467c9eb7dd31 ("tests/functional: update x86_64 tuxrun images")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
Acked-by: Alex Bennée <alex.bennee@linaro.org>
Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261112133320.418012-2-marcandre.lureau@redhat.com>
Message-ID: <20261126143607.2374676-6-alex.bennee@linaro.org>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

diff --git a/tests/functional/aarch64/test_tuxrun.py b/tests/functional/aarch64/test_tuxrun.py
index 2ff321582d3..035984d8e3e 100755
--- a/tests/functional/aarch64/test_tuxrun.py
+++ b/tests/functional/aarch64/test_tuxrun.py
@@ -17,10 +17,10 @@
 class TuxRunAarch64Test(TuxRunBaselineTest):
 
     ASSET_ARM64_KERNEL = Asset(
-        'https://storage.tuxboot.com/kernels/6.18.54/arm64/Image.gz',
+        'https://storage.tuxboot.com/kernels/20260930/6.18.54/arm64/Image.gz',
         '39f4633bbcb444267d4d829bd28d8868a287c4c160cda64b0fd23fb090571c4e')
     ASSET_ARM64_VMLINUX = Asset(
-        'https://storage.tuxboot.com/kernels/6.18.54/arm64/vmlinux.xz',
+        'https://storage.tuxboot.com/kernels/20260930/6.18.54/arm64/vmlinux.xz',
         '6487eb113ef6e841aedab6cb6fa704006377d68f64dd544570aa42f462a52b85')
     ASSET_ARM64_ROOTFS = Asset(
         'https://storage.tuxboot.com/buildroot/20260924/arm64/rootfs.ext4.zst',
diff --git a/tests/functional/riscv64/test_milkv_duo.py b/tests/functional/riscv64/test_milkv_duo.py
index 6a7e2a5d196..fdc83d7c828 100755
--- a/tests/functional/riscv64/test_milkv_duo.py
+++ b/tests/functional/riscv64/test_milkv_duo.py
@@ -14,11 +14,11 @@ class MilkvDuoMachine(LinuxKernelTest):
     timeout = 120
 
     ASSET_KERNEL = Asset(
-        'https://storage.tuxboot.com/kernels/6.11.9/riscv64/Image',
+        'https://storage.tuxboot.com/kernels/20241122/6.11.9/riscv64/Image',
         '174f8bb87f08961e54fa3fcd954a8e31f4645f6d6af4dd43983d5e9841490fb0'
     )
     ASSET_DTBS = Asset(
-        'https://storage.tuxboot.com/kernels/6.11.9/riscv64/dtbs.tar.xz',
+        'https://storage.tuxboot.com/kernels/20241122/6.11.9/riscv64/dtbs.tar.xz',
         '97e5e65a7e6c68303e53486af120c0846ee8df572e9c15f0c4dccb831d0cef4b'
     )
     ASSET_ROOTFS = Asset(
diff --git a/tests/functional/riscv64/test_tt_atlantis.py b/tests/functional/riscv64/test_tt_atlantis.py
index 48abd5cd27c..7cd5234432d 100755
--- a/tests/functional/riscv64/test_tt_atlantis.py
+++ b/tests/functional/riscv64/test_tt_atlantis.py
@@ -14,7 +14,7 @@
 class TTAtlantis(LinuxKernelTest):
 
     ASSET_KERNEL = Asset(
-        'https://storage.tuxboot.com/kernels/6.11.9/riscv64/Image',
+        'https://storage.tuxboot.com/kernels/20241122/6.11.9/riscv64/Image',
         '174f8bb87f08961e54fa3fcd954a8e31f4645f6d6af4dd43983d5e9841490fb0')
     ASSET_ROOTFS = Asset(
         ('https://github.com/groeck/linux-build-test/raw/'
diff --git a/tests/functional/riscv64/test_tuxrun.py b/tests/functional/riscv64/test_tuxrun.py
index 6203a45060c..b470c05300a 100755
--- a/tests/functional/riscv64/test_tuxrun.py
+++ b/tests/functional/riscv64/test_tuxrun.py
@@ -17,7 +17,7 @@
 class TuxRunRiscV64Test(TuxRunBaselineTest):
 
     ASSET_RISCV64_KERNEL = Asset(
-        'https://storage.tuxboot.com/kernels/6.11.9/riscv64/Image',
+        'https://storage.tuxboot.com/kernels/20241122/6.11.9/riscv64/Image',
         '174f8bb87f08961e54fa3fcd954a8e31f4645f6d6af4dd43983d5e9841490fb0')
     ASSET_RISCV64_ROOTFS = Asset(
         'https://storage.tuxboot.com/buildroot/20241119/riscv64/rootfs.ext4.zst',
diff --git a/tests/functional/s390x/test_tuxrun.py b/tests/functional/s390x/test_tuxrun.py
index 1dd662aaaf0..420e7146bb1 100755
--- a/tests/functional/s390x/test_tuxrun.py
+++ b/tests/functional/s390x/test_tuxrun.py
@@ -17,10 +17,10 @@
 class TuxRunS390xTest(TuxRunBaselineTest):
 
     ASSET_S390X_KERNEL = Asset(
-        'https://storage.tuxboot.com/kernels/6.18.54/s390/bzImage',
+        'https://storage.tuxboot.com/kernels/20260930/6.18.54/s390/bzImage',
         '5efeb31754b211440e1595ab11355bb006fe78a2c0604ed0a8c55c4598b71aec')
     ASSET_S390X_VMLINUX = Asset(
-        'https://storage.tuxboot.com/kernels/6.18.54/s390/vmlinux.xz',
+        'https://storage.tuxboot.com/kernels/20260930/6.18.54/s390/vmlinux.xz',
         '5bbd4d34e0950f88053a9bfd16078896df4b1ee1696fc2ad62488e681a6bdd8e')
     ASSET_S390X_ROOTFS = Asset(
         'https://storage.tuxboot.com/buildroot/20260924/s390/rootfs.ext4.zst',
diff --git a/tests/functional/x86_64/test_tuxrun.py b/tests/functional/x86_64/test_tuxrun.py
index 1a1138d16ae..d2e6008ae70 100755
--- a/tests/functional/x86_64/test_tuxrun.py
+++ b/tests/functional/x86_64/test_tuxrun.py
@@ -17,10 +17,10 @@
 class TuxRunX86Test(TuxRunBaselineTest):
 
     ASSET_X86_64_KERNEL = Asset(
-        'https://storage.tuxboot.com/kernels/6.18.54/x86_64/bzImage',
+        'https://storage.tuxboot.com/kernels/20260930/6.18.54/x86_64/bzImage',
         '24a3ade610c2cc426ff821050de8a35930b0371357d94cc2c334abac6658552b')
     ASSET_X86_64_VMLINUX = Asset(
-        'https://storage.tuxboot.com/kernels/6.18.54/x86_64/vmlinux.xz',
+        'https://storage.tuxboot.com/kernels/20260930/6.18.54/x86_64/vmlinux.xz',
         '77bf44cca48c9c1b9c142e16a2311d58b8ae3462b61bce44bcaf9243b5f26628')
     ASSET_X86_64_ROOTFS = Asset(
         'https://storage.tuxboot.com/buildroot/20260924/x86_64/rootfs.ext4.zst',
-- 
2.47.3


