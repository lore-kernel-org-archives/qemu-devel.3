Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8D8606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 01:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=JWmS7LDB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYD60-0001AD-1p; Mon, 30 Nov 2026 20:55:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD5v-000183-1R
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 20:55:49 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD5s-000239-Pg
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 20:55:46 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-89ecfdbe443so1069500b3a.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796090143; x=1796694943; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k4CHS/jiRgJNR0euKVg98jUvQFXWrPC5bCDxa1JZM4w=;
 b=JWmS7LDBNnKmI03h1vH2RVLjZ8yX3bGTII6g3sGL8Z08WLtLXT1FXg09fyrUMyFgMN
 vlbxkKS71k16QKIf0KSqtbsjgxdMD17wGBfHTMdpoXiAWmPE5bXrp/PZ1zTKHbG4qGII
 yUDSV72tFWXko/jNjGTosjMKTpc/Qq0XmB0xtXip5B3LgZQWyzGBiMm4xHVVY2999699
 Z3ox0dZ25oXawFqnQUFaEAMNaKTQU7Xzm+g/72xPaY+G7JhdRdoU/06qYA8H5g/DUFCJ
 Xqj6uT+gPVjFhAjHEiLy3hpDfJ89T2gAZPxuvs1UKlmOBQcyfwZGofN5lK38xhFKT+A2
 R8YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090143; x=1796694943;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k4CHS/jiRgJNR0euKVg98jUvQFXWrPC5bCDxa1JZM4w=;
 b=l79vGjLMaoThl6PDfs8XyN9vARTF2D7nuAT6g21ygO6dZS2vAl1SSjErymFdaxh8W8
 JKm3lBLH3M7LMqZAOIXWQcVPPw1m7OTypSWsM5X1EPZX5B6fiAmqNX4t1dNaXwdUw3FR
 oRjgE3qil3tTKbB4VKQLdAY4bLJXfSRo6q+HjCEWMpeYTBdlUkjRHNAvLbSk5YM44/QK
 I/nZYEOiypTkCXbPl5mF62MIgNfQ7LjCQdvgNKU2K+M33V0Dm0qtw5OBSYj1UDhjoO8Z
 ocimXwSZSZSuj2TZhajWFhs/oi5hWkn9+eS3W1zRUpALBEP6+OXWx8g8uEbsZlNFDQYy
 08pA==
X-Gm-Message-State: APuU4Z+Wh8j15BluX/QvkMd6ds35cxctb+OcQzbUawczflRYHPBTjfQc
 0JJCpfudjibamxuuuCzIXchcAwGwDHqB4EEsGlp9Nj1SJwBJyDcGoF10m7Z7jDTFjuFFgI1jzq4
 x7sWZwDs=
X-Gm-Gg: AZFdTZeb9HrdIRDTNh5DnDjZCcdrHftOjDeWyLOy+PPn6LMz7DVf4ENNT8piXhWCmEd
 RUMAlrPpzAhPGsqNt6nmhaUey0F89a1RVJFxXQ2RNamZXGMH8DK69EVUkkxwU9YuioeyfuSOfbL
 y+76HgIJ172nfbxNIRgYJzapk5G5Iop+wL5WOTuC0XfW6r6RA39hTJfBMZNNW2Ds2nLUICH8Qkg
 SLH2N95coFZbGaH30E20B34BURvI0M+XPI+JD0M4WUTuFYgAUJ8euffTeUaAnoHIM28ivyxSQmH
 R7Hm2GWhlpjjYx3A7IgnwxhNF2xWuvj12yvHQiYcMnNrVsLXnzZO7TefXXsJ+J0LYI/obHrb1AK
 3tybQzV4EDhHgWo9cBFjZrZbfO0sV27fYJyRhouxU2YVLmcekEsBfhboTAxiX+5n4RTcw2kj8eq
 BfUIAGlo2i3UFcEqCEmxeOgY0dZHWCQ8SSZagqauG9Vwg7hjJDqbb+yChFqtse8kLEkC2Ca4Nuu
 jNTRquQA1MCB4NBmwdFx8C4ndGdxMagFPhzhYtCrLIgsraA5dhdq0CveNoB+9Dn1NOh8Y5pdGUY
 LO1b/4D89PRdrrnfe/pgrnLFFbPYO7zcOwYd6LJD4NqTJUchqgLarOlZXX/9/qTMInuWaToixzI
 SUp1ZFnBx
X-Received: by 2002:a05:6a20:2d0c:b0:3f8:fc10:f77b with SMTP id
 adf61e73a8af0-4014611917amr61547331637.0.1796090143565; 
 Mon, 30 Nov 2026 17:55:43 -0800 (PST)
Received: from lima-default.local.tenstorrent.com ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87353b333sm18566573b3a.40.2026.11.30.17.55.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 17:55:43 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-riscv@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Michael Ellerman <mpe@kernel.org>, Joel Stanley <joel@jms.id.au>
Subject: [PATCH v4 7/8] tests/functional/riscv64: Add RCPU to tt-atlantis tests
Date: Tue,  1 Dec 2026 11:54:34 +1000
Message-ID: <20261201015436.3443-8-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201015436.3443-1-portias@oss.tenstorrent.com>
References: <20261201015436.3443-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=portias@tenstorrent.com; helo=mail-pf1-x42c.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This updates the tt_atlantis tests to test Ascalon boot with the RCPU
enabled and disabled, to ensure the RCPU modeling or firmware does not
break Ascalon. It also adds a test that the RCPU boots the bootrom image.
Both tests pull in the bootrom image built from HILT[1], the firmware
project for the RCPU on Atlantis.

[1] https://github.com/tenstorrent-riscv-software/hilt

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 tests/functional/riscv64/test_tt_atlantis.py | 36 ++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/tests/functional/riscv64/test_tt_atlantis.py b/tests/functional/riscv64/test_tt_atlantis.py
index 48abd5cd27..9e32967b6d 100755
--- a/tests/functional/riscv64/test_tt_atlantis.py
+++ b/tests/functional/riscv64/test_tt_atlantis.py
@@ -21,9 +21,33 @@ class TTAtlantis(LinuxKernelTest):
          '9819da19e6eef291686fdd7b029ea00e764dc62f/rootfs/riscv64/'
          'rootfs.ext2.gz'),
         'b6ed95610310b7956f9bf20c4c9c0c05fea647900df441da9dfe767d24e8b28b')
+    ASSET_HILT = Asset(
+        ('https://github.com/tenstorrent-riscv-software/hilt/releases/'
+         'download/v0.0.1-alpha/hilt-rom.elf'),
+        'e5d645b70681993f23fae4ef8bdb89b59501d310934adf781e90877874bb094b')
 
-    def do_test_riscv64_tt_atlantis(self, connect_disk):
+    def do_test_riscv64_tt_rcpu(self):
         self.set_machine('tt-atlantis')
+
+        hilt_path = self.ASSET_HILT.fetch()
+        self.machine += ',x-rcpu=on'
+        self.vm.add_args('-smp', '9')
+        self.vm.add_args('-device', f'loader,file={hilt_path},cpu-num=8')
+
+        self.vm.set_console(console_index=1)
+        pattern = 'HILT bootrom'
+
+        self.vm.launch()
+        self.wait_for_console_pattern(pattern)
+
+    def do_test_riscv64_tt_atlantis(self, connect_disk, rcpu):
+        self.set_machine('tt-atlantis')
+        if rcpu:
+            hilt_path = self.ASSET_HILT.fetch()
+            self.machine += ',x-rcpu=on'
+            self.vm.add_args('-smp', '9')
+            self.vm.add_args('-device', f'loader,file={hilt_path},cpu-num=8')
+
         kernel_path = self.ASSET_KERNEL.fetch()
         rootfs_path = self.uncompress(self.ASSET_ROOTFS)
 
@@ -48,9 +72,17 @@ def do_test_riscv64_tt_atlantis(self, connect_disk):
         self.vm.launch()
         self.wait_for_console_pattern(pattern)
 
+    def test_riscv64_tt_atlantis_rcpu(self):
+        # test Ascalon with the rcpu enabled
+        self.do_test_riscv64_tt_atlantis(False, True)
+
     def test_riscv64_tt_atlantis(self):
         # tt-atlantis machine has no PCI host yet, so no disk
-        self.do_test_riscv64_tt_atlantis(False)
+        self.do_test_riscv64_tt_atlantis(False, False)
+
+    def test_riscv64_tt_rcpu(self):
+        # Test the RCPU console
+        self.do_test_riscv64_tt_rcpu()
 
 
 if __name__ == '__main__':
-- 
2.43.0


