Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBD0606A6A9
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ul2TDIwK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBY-0003Wt-Ey; Mon, 21 Dec 2026 19:57:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBE-00024F-QN
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:40 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBC-0007wI-Hk
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:40 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so106018b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900997; x=1798505797; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8R1VWXnkzks0WbtlBbMXH3lgAwm/gGLDCq+SMVN0LpE=;
 b=ul2TDIwKxMpjyHnSrLiCtkipoeqNgGtz4ObdOD0xR+/krrXdJ9Uo0WdSNZa0uNWFDD
 YzuxkWxB7TWvMNPQ3apqMRBwCciOhlAmdi+gfoIBWBfT5zzjEPf/U7IN/zPhgd5mk247
 +kt2tsxb6wX+Cz6OOAqeR+CsJwgFgohMS1ijQplI4tt2WJ+R8Klflsjl79yS7z2kNk1q
 Xj9HMJMAjFzlbKsL7JeqxumfQhxWuk1mlIsQ6jbAR/fKgQPiLEt3qVFwVQPF6Mzo33xV
 Onuyc6RNQxAOb7RQdhhLm6ljJ9MQMdrGXr49wbnMEStqB46XlqbxS2SNTiZY1xVSo/f0
 CnJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900997; x=1798505797;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8R1VWXnkzks0WbtlBbMXH3lgAwm/gGLDCq+SMVN0LpE=;
 b=ErJOuoWP4SaMgQyz1noxSIW8FRSUnDLlXOP4C3j1Q+rp8we0eokq0MJCbr/RcLpLgf
 ZGYlp1i9wjSCaamkwdKvo2ySDzNzYt4Rkf1FgPIXi/oIejXyUaDL/BYCjfDwKiyin4Bm
 nKRokjZYCvbnAhQcSaE0uk9hG6M8iooUTa2jwdcnPI9Kho7hbV4Ex2PAm7LpHduuclWO
 MjGczUlIwaRESopc7bgfWijRQqjKlU+29aOHtKi3RSyphRiOK/VU6QMlg6Nzq1owh93V
 DIN/xBbjmVCW127C1dNzMovDAtALLNVN+1urYYtCx+WEa/IMoEjXh9/7wwpIsgzMsTlR
 23vg==
X-Gm-Message-State: AB4q+uGXZPKPbQBhVB5C2vlWyoY/iSbLmaXgGVGJQAsN0DCovn7hX+fS
 DBTvpTk++XF2dZ1xNGQ0WUYw/N7DSvcZHO2hbRK4fv/on1Y6ng+sfRWmIy+Dndyi
X-Gm-Gg: AZFdTZdd9m972MBF2nqWtb7sMCofzqFPPoSGi8DQExiGHMe9jAXzJg1O/AnKMoOD6RP
 y5UeiY2M75fNl6fQ1/7Y3djUrYxOFvjNRfq6ktiWrqCZ15j0JAcSp3zP3wRtG6hyPVQnqh5YwgG
 loMmCrqhpXLbXWdkMz/cP+I5EFLH0N7NNlY5Lm9LnXqYw0Hiif0nx8b4QIziXxGjAEzLDPKyYCk
 yeuYQ8p8Iu6ywwXS6MKZ0U/3kT7ehYxLz1PD3hRUI0ADALw//Mf+ucjOQ9qsWjgRuX/B1493K8c
 LwohNeE/0ZNR5fTjiBaepwnqDm/+gOJKJOnhrumZmJBm4OF1ZY1NHrZgAnDbNCmnoEMk9pIuv1d
 fwvXpz+zJc4Lp2xcLZW9qJ3hdl+k5aPDLBgctdLxbyTm86iOjiBXeWJMgPKu/72ArFoLseR8I7G
 MvId7TkNmpH6gtJNexzG4k8Dl8hyoApU5vewFza/km4jeOCabma641C0/LFf0PicnZIwA6HQt1y
 tJgkh8OfxeDMNeDQDacMIT1tuA8whm1a0qosZFKaBTBar0NvIpvlOmVTYW4o9wZopfjt/zT2Yk/
 vyKNmZB+TQwU+c+ouxiz163LcGJP3Ay/aYW/YHFEacgj+LzaZ/iv4KC+K93eySXSKC3zF7YTJ3E
 yvXeIYm4CkTMFKg==
X-Received: by 2002:a05:6a00:9289:b0:8e3:873e:ccb5 with SMTP id
 d2e1a72fcca58-8f274e02524mr329338b3a.41.1797900997097; 
 Mon, 21 Dec 2026 16:56:37 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:36 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 65/91] tests/functional/riscv64: Add RCPU to tt-atlantis tests
Date: Tue, 22 Dec 2026 10:50:56 +1000
Message-ID: <20261222005122.284896-66-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Portia Stephens <portias@oss.tenstorrent.com>

This updates the tt_atlantis tests to test Ascalon boot with the RCPU
enabled and disabled, to ensure the RCPU modeling or firmware does not
break Ascalon. It also adds a test that the RCPU boots the bootrom image.
Both tests pull in the bootrom image built from HILT[1], the firmware
project for the RCPU on Atlantis.

[1] https://github.com/tenstorrent-riscv-software/hilt

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
Message-ID: <20261201015436.3443-8-portias@oss.tenstorrent.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 tests/functional/riscv64/test_tt_atlantis.py | 36 ++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/tests/functional/riscv64/test_tt_atlantis.py b/tests/functional/riscv64/test_tt_atlantis.py
index 7cd5234432d9..81c786d1123d 100755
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
2.56.1


