Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8363C606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UJLQsWed;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T5ZSzW1L
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xboCW-00015g-0d; Thu, 10 Dec 2026 19:09:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboCS-0000tK-GD
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:09:24 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboCQ-0005vU-85
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:09:24 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB06ohY3930197
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:09:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FlPb9/4PdAYQk1qn0RxH6JC4NvuAe9pvzzbxft6w1qo=; b=UJLQsWedRMvz37Uc
 m4j3z3ubFIwEMlRP99p54BDXgDT51vQuIabihsRoQi/zeRE1K79KXavZiiL6Efyy
 KPRK46ZjW39h3faraAiucbY45JIcusVjLNc79bw+omB6/2gEwCEum2OSFPtMYVz+
 CL3ZhU/vsmvcf7UNRcpwtc0NMPioOlKBOmD3OmXt13REU1Tv0lXPPf3bfY32Ks6N
 Q0UYHW88mdydj+A6UWoFKTvkX86W9HhBJb96GnMg8WMpS2P5Z2uViPSi4bFLJGB2
 VPeCleQAO34q9KFxhAinIiHF7ZujqG55ZZHi9np43vGRRJyDbBBl/hkzFoBszw/5
 pB1x9w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp809p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:09:21 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-9a12a786133so185824241.2
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796947760; x=1797552560; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FlPb9/4PdAYQk1qn0RxH6JC4NvuAe9pvzzbxft6w1qo=;
 b=T5ZSzW1Lhd/5Oargb/jb0Gh13xPME7K4FrdSpaFRE0CS6XBeMQ6DBxqaHh7YDSChIg
 UKShx4b1PibCA9F6npLBTxHYbgp8RwsHRkFp1Y4aA+hjMjY6f8yj3+lWpGY94+6oFYXw
 loh9P6eQtiCKiVOZqYSICw0LG7xzhb0/vBRQDCpXvv/1eLIt/uM5E0nNyljEnUFk0wSW
 phRjvsv2vtW8IZB2fWAdrVqo/l8Ij6aC8RPpoOvkwQ7XF8FGxfZ5Z2eqiW1EfG8VLQCf
 CBS8EqzNA03WTuILC9SSTq0Cagps6I3uDn5bS+EzqgRG4nFJj96f+GN8nO4G2nzlQT1G
 /ISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947760; x=1797552560;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FlPb9/4PdAYQk1qn0RxH6JC4NvuAe9pvzzbxft6w1qo=;
 b=GsQr9x/4ZBlCn4epjXXQ+HYLBo9sz/Q6gDAGmnW8AS3PH9dMPIAxQr2GhO3GGdyPVr
 ZpXdcpTCTOsHN+1EtYepUJO69BIelnITrlBxYr7968BswEhxzX3tNIi3TGKBZ/5X4dkM
 lRIb6eDN61kpTBJgXzBdc3SgwZPWcyHKKlT+lbNm1+eMagQSujsrSoFOHJGE55oR7cxc
 qvQ/Z5GyITiuJqCosVnK9byBvy1VdGpXv76zUEoDJBl6pNJU5trwlF99nPbHGUjaFya0
 Z1ms2rMA49wd4vJjz0tcqV7Gz4UxB9qM7IdtgpLm+0zZtZFtUNx9pNd/DmK7tMc/ml2Y
 lmRw==
X-Gm-Message-State: AB4q+uEiCYY+NhS4OinjQ+x7Oc6jP8ozZutKhll43PkMu00zGXizrBeV
 5Hk4mzl8DTyMIHpz/f7a58UpR+BhTHTlqJxoHVi8adINiaMNWY0uZWD9CM0tYeUUBIxuwm0z+2Z
 zNq4eBHBfSSdz1BVNjYAFktB2V4gc6EOy1QPlP0lEGbODaTEt2/oT1RykzdhiOasq6Evb
X-Gm-Gg: AZFdTZd/9QX4R+ZSxpCN7EoBWO8gEGPF43n00m3AxntPM585K7uZJulTL18JASM71Rt
 fejDN20fB+KyQR5i5R9p2eBnvUpKNDmiHN5+vB2YLxMBKlrtPvSwByAKXUTJMxbzrHXFwaJkI3l
 kGjNVB18E3l/n8H+ToiHcGKOIyWOy+fB6wVfgwwRZjImNYLL73y4ntQWgbfnpeO23MUGpsS7UUo
 ZWh2Krei1H9w5xlkAkcKA/5b7Sz6AVVYo2/QSHXtxboHw6PoQkIYMvJX6WO9EYlfYWbL/IuzO/S
 NZMVi4zsj13AX5zGwxCkn8PFC8wgKSTrGWOzmuqkHhw6qpSGHWSZibKWJ64vngUU/PC0FVd1qvX
 GNkF+rYFP7R9eYW8kedN895iPQREJXYGuyJGYTzTBHg7z5uiCyFQkicywD+kDIKDX3PkuowlW8+
 M1YxtTp6YVWyNhUdbd2nBllnTG
X-Received: by 2002:a05:6102:418d:b0:7cc:2946:7f80 with SMTP id
 ada2fe7eead31-7db733e57bemr722994137.35.1796947760264; 
 Thu, 10 Dec 2026 16:09:20 -0800 (PST)
X-Received: by 2002:a05:6102:418d:b0:7cc:2946:7f80 with SMTP id
 ada2fe7eead31-7db733e57bemr722971137.35.1796947759788; 
 Thu, 10 Dec 2026 16:09:19 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e341f72807sm1519991f8f.30.2026.12.10.16.09.18
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 16:09:19 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bernhard Beschow <shentey@gmail.com>,
 Sven Schnelle <svens@stackframe.org>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Thomas Huth <th.huth+qemu@posteo.eu>, Zhao Liu <zhao1.liu@intel.com>,
 John Snow <jsnow@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6/6] tests/functional/i386: Test QBasic BLOAD into VGA memory
Date: Fri, 11 Dec 2026 01:08:29 +0100
Message-ID: <20261211000829.3396-7-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211000829.3396-1-philmd@oss.qualcomm.com>
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX5vpDg4bAA6SN
 gIZl+kTy2aiYUqfUmUpCQ0QwdKOtAW157CAR7iA8AbojHl1FqXTbTQqzcdk9kBNJR7QKUgxjQh5
 FChS0cThmbruZAiQxtOnA9FDp50OW0Y=
X-Proofpoint-GUID: sR7038SZPQmYWl_MIrugp7yWuf2O9a3j
X-Proofpoint-ORIG-GUID: sR7038SZPQmYWl_MIrugp7yWuf2O9a3j
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1b3f31 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=UdoOVTzMAAAA:8 a=EUspDBNiAAAA:8
 a=rXN5VV1TlSQ9I8S5RGMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=vjU2_NAFTuDQlPl8oFLe:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX//Y7X+O5N0oV
 zb25DNpT79mkd8SopKHXWKV2ju0Xc460Cswphpu/CX1gLEqVNTZdNEFoZcACszmUxkXVn60ZKc/
 /ceCBE7RvbAR1cJTYYOCMe4C2ycWiDQfyx3E9XCI5bBEVrS9UDRx06BUME42hHlwwsnz8H4tNu6
 +jVPJoNlPV+GbbJu3gzHwXg0PbsUZ44bsxtVP3ljqKyS7hlN9XuqVSzuhfuFeEjIpaV/sEWCqPb
 uAIsjHLXc22eKpSuF/WL+bLa3/ew387pp6y4KF6zpMfAKYLdBERIKmTRKnmJRs1Tx05yZOIrANB
 IdBexRy54ABnXz+LuoaUaz8Oc0S31Owq2zcxoJo9CKHv17Ra+iNn/hi0YHNChcFgYlGTqLL5bst
 ehVY+iRsCsYIj0dE3dlGeFCWL7XkFQ6glBqlWGTTURS13thMR7HcyPVCEQbihUl7qhhDOrAFgtG
 6kSFuzEUGFoZhjPbHJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

Boot MS-DOS 6.22 on isapc and BLOAD a picture into B800h from
QBasic. MS-DOS reads it from floppy by DMA straight into VGA
memory, which restrictions on DMA to MMIO must not break.

MS-DOS is fetched from an abandonware archive, so the test needs
QEMU_TEST_ALLOW_UNTRUSTED_CODE=1, mtools and a 7z tool.

Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
Link: https://lore.kernel.org/qemu-devel/7e4fd726-07e9-dc09-d66b-5692dd51820f@redhat.com/
AI-used-for: tests
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 MAINTAINERS                                 |  1 +
 tests/functional/i386/meson.build           |  1 +
 tests/functional/i386/test_msdos_vga_dma.py | 83 +++++++++++++++++++++
 3 files changed, 85 insertions(+)
 create mode 100644 tests/functional/i386/test_msdos_vga_dma.py

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc438988..7627d59b0f23 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2137,6 +2137,7 @@ F: include/hw/isa/superio.h
 F: include/hw/timer/hpet.h
 F: include/hw/timer/i8254*
 F: include/hw/rtc/mc146818rtc*
+F: tests/functional/i386/test_msdos_vga_dma.py
 
 microvm
 M: Sergio Lopez <slp@redhat.com>
diff --git a/tests/functional/i386/meson.build b/tests/functional/i386/meson.build
index 23d8c216be7b..a17c7367f822 100644
--- a/tests/functional/i386/meson.build
+++ b/tests/functional/i386/meson.build
@@ -5,6 +5,7 @@ tests_i386_system_quick = [
 ]
 
 tests_i386_system_thorough = [
+  'msdos_vga_dma',
   'replay',
   'tuxrun',
 ]
diff --git a/tests/functional/i386/test_msdos_vga_dma.py b/tests/functional/i386/test_msdos_vga_dma.py
new file mode 100644
index 000000000000..d375e43c07b5
--- /dev/null
+++ b/tests/functional/i386/test_msdos_vga_dma.py
@@ -0,0 +1,83 @@
+#!/usr/bin/env python3
+#
+# Functional test: floppy DMA into the VGA text window (B800h) on isapc,
+# from MS-DOS 6.22 QBasic: "DEF SEG = &HB800" then 'BLOAD "PICTURE.PIC", 0'.
+#
+# MS-DOS reads the whole sectors of the file straight to the BLOAD address,
+# so the ISA DMA controller writes to VGA memory. (FreeDOS does not: it
+# reads into a bounce buffer for segments from A000h up.)
+#
+# MS-DOS is not redistributed: the archive is fetched at test time and
+# checked against a pinned hash. Unpacking it needs a 7z tool on the host.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+import struct
+
+from qemu_test import QemuSystemTest, Asset
+from qemu_test import skipIfMissingCommands, skipUntrustedTest
+from qemu_test.archive import find_7z_tool
+from qemu_test.display_vga import VgaText
+from qemu_test.input_keyboard import keyboard_type_text
+from qemu_test.msdos import msdos_boot_floppy
+
+MSDOS_MEMBER = 'Microsoft MS-DOS 6.22 Plus Enhanced Tools (3.5)/Disk1.img'
+
+# Loop forever, so QBasic does not draw over the picture
+PROGRAM = (b'DEF SEG = &HB800\r\n'
+           b'BLOAD "PICTURE.PIC", 0\r\n'
+           b'DO: LOOP\r\n')
+
+
+def picture_file():
+    '''
+    A BSAVE format file: a 0FDh identifier, then segment, offset and length
+    (little endian words), the data, and a 1Ah end-of-file byte.
+    '''
+    data = VgaText.colour_bar_cells().ljust(4096, b'\0')
+    return struct.pack('<BHHH', 0xFD, 0xB800, 0, len(data)) + data + b'\x1a'
+
+
+@skipIfMissingCommands('mcopy')
+# MS-DOS is a binary from an abandonware archive
+@skipUntrustedTest()
+class IsaPcMsDosVgaDma(QemuSystemTest):
+    '''Boot MS-DOS on isapc, run QBasic, BLOAD a picture into B800h.'''
+
+    # Third-party abandonware site, not redistributed by this repository
+    ASSET_MSDOS = Asset(
+        ('https://winworldpc.com/download/'
+         'c38fc38d-68c2-bbe2-80a6-4b11c3a4c2ac/'
+         'from/c39ac2af-c381-c2bf-1b25-11c3a4e284a2'),
+        '3e5916663284e39e793ef1dbec61c7893b20ece3a7a2847946f0b6624603d76f')
+
+    def write_file(self, name, content):
+        path = self.scratch_file(name)
+        with open(path, 'wb') as fobj:
+            fobj.write(content)
+        return path
+
+    def test_isapc_qbasic_bload_into_b800(self):
+        if find_7z_tool() is None:
+            self.skipTest('a 7z tool is needed to unpack MS-DOS')
+        base = self.archive_extract(self.ASSET_MSDOS, format='7z',
+                                    member=MSDOS_MEMBER)
+        boot = msdos_boot_floppy(
+            self, base, [self.write_file('T.BAS', PROGRAM),
+                         self.write_file('PICTURE.PIC', picture_file())])
+
+        self.set_machine('isapc')
+        # The default -vga none would leave isapc without an ISA VGA
+        self.vm.add_args('-vga', 'std',
+                         '-drive', f'file={boot},format=raw,if=floppy,'
+                                   'index=0')
+        self.vm.launch()
+
+        vga = VgaText(self)
+        vga.wait_for_line('A:\\>')
+        keyboard_type_text(self.vm, 'QBASIC /RUN T.BAS\n')
+        vga.wait_for_colour_bars()
+
+
+if __name__ == '__main__':
+    QemuSystemTest.main()
-- 
2.55.0


