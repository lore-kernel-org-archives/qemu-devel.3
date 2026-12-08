Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C6F606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hyAH969L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S11fPqdl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xar20-0000lT-Mg; Tue, 08 Dec 2026 03:58:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1x-0000hp-DI
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:37 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1t-0008D9-GB
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:37 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B887GLF2872397
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 08:58:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=BRT7zd4aQef
 lXPrZV9s0mRDCDbGhB3B2MiTPlaA7bH0=; b=hyAH969LVAiZ6p02otlxQjBLqWu
 erbAjqHVn+9X/8C658Nqlc7Vx6W3xdYkHTbGnhcj4l6u4nxZSY2QVrx6Pf7/Bv7G
 zdl2cAUal2DDz8lmt5MbvD8LGEHXxgMNMN08/SkMlHV06DeiAU1PwfXkWNSAmcCG
 UeRcEd65YEsCA4zl95CH6vdftgveMrOfgPSX6RiwvLJFSR1m/qBoTkozL+oGt4VA
 xEscxMpO0znIboGd9BNz3USJyqCwUF1r0vkDwklI+1KILJAdRmDxdj71J0U6N62Q
 LttsZRq+XgPOi/1CxT1gxOPi8MJI0+TBJxlhuyTgqsRRQVLz6upZwQ9ca0Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n86dw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:58:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-387504e12dbso323431eec.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 00:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796720300; x=1797325100; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BRT7zd4aQeflXPrZV9s0mRDCDbGhB3B2MiTPlaA7bH0=;
 b=S11fPqdlv5htbFELAeRCfr9M+1wOcHnd4SZxl7ggMpgkLHwpmlh2hMsN+wIsJAO6Sc
 /zXe1mOoQoZ8Zl4VChFxXL4UhF0X2yQqBVfReKrq4WD3Pdl1kt+WzeGJvHPP/c0RNnjM
 C0KMAWJOvRAt1rZI2Y8tU0xNAGziPexmHhhbMJAhaRTWgmMDQttnMUy084W2vuaCijkq
 UAq3mLxB8D2n0FYhlsCYbQR6Xcz6z8EIzji/5OK6r8COced6urtyFXhRGVf5podz1j7q
 7MBKRHFacYp5a1tKT83fXgaOQIXo05WgvG02nLnad9+UZPTiqOvJUsAH6q7AZ7O79OPx
 boxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720300; x=1797325100;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BRT7zd4aQeflXPrZV9s0mRDCDbGhB3B2MiTPlaA7bH0=;
 b=wA9TYaQlNkOIAlQeP96icGY+BmrMEzuJfVNUR22Nl4r/bA0TidZ+6UsHbBKyJrZMqS
 4Cm+5EzfhzL6f6JJgoN3vgSbo7FhcRVBiq5u+i7u7ft/N04k2BczgXJ1NWdBPUGhLYrb
 9evOL630cYkOgYL8q9LnJEMvuAc216Sx8BGVsbZ7v1zVhVi/HVZYrWz7J/fx8EsvmG6N
 vPXacWvQcihalnUi7cJhxmPsut8S2YGGhsJdx/XlrKzdtpXq8RSF/EhWIVQ29w1xp4IH
 aVSorBBRQn/o6wx8FX8rsk2hQl/xN1R8NOF8XOx2eDAJ0ZqUOaQ17nrepgyZhAgfi1PR
 q7ow==
X-Gm-Message-State: AB4q+uEo2xTw8XiSPs4qjNjc9CB+ggen5K/DzHnEZbPmNwhpqjic2fcG
 fiU2TGD/rl6/p+DTo+sW4BhcSELIF4wmR+QfYuKAxFYFn9Zmpk8AvF3VyHEolPpxJSzzm+43IGy
 hbIg19//vSEFdSItvTQg31KZOEvT0JaoYTREaFj/UojAJxfmAm+8KVr/ELFysRHbFgQ==
X-Gm-Gg: AZFdTZeHr/CUkHz5h2WfkvnO4hquVODE58DB7zyY1XC10jXHcJ2IRonvxeTz/a2dtLR
 f4oDu5aTdifAsrMefuUu3WIxnXvRbVjUIy+eBGXNBLE5nPzizXyw/ica5E+mUBukRgeeyxdfPGb
 TQY49lZZmGnXPUQVO86WdL9OzNvq59jiXkyx5s0kF6aqUCIpuAwUBqwOUDx3bMU6P1HsuC00Q0f
 gOJYjfJJVMTubC4qBwgioZWm68l6r5LmVy2CODZd47wiI17+fnVg/w9GNxqZ3QvWN2RLJxLQ7tH
 9bKCKSg8g64TWyXnqc+n4CEhD6qMO4Hu5RlPhD2yLa1xglWWoaEOCM1BP1paYLhImYpGrYFfYH2
 PIX652x9P6GnP8+yIxBVY9EtvZNhyGTtrZWK4K6pj1NRSg2HmK2e6jN0PmRc28gPEpSoipyl0vI
 tY57dv3Y25CqRnfSnI2BjS5coW+lLyfKdPuS349gEMyuNLVNa7/RcUy8KTHwXsLakB5z1lhMK15
 hagDUB7DOF7s9hImocm/XQHeoNH4s/2gnqlPSSrucl+idSRgg/l8NAnM4UqC6Iw9w==
X-Received: by 2002:a05:693c:83c4:10b0:386:a8e0:ac22 with SMTP id
 5a478bee46e88-3876045daebmr17845684eec.0.1796720300379; 
 Tue, 08 Dec 2026 00:58:20 -0800 (PST)
X-Received: by 2002:a05:693c:83c4:10b0:386:a8e0:ac22 with SMTP id
 5a478bee46e88-3876045daebmr17845644eec.0.1796720299617; 
 Tue, 08 Dec 2026 00:58:19 -0800 (PST)
Received: from hu-slingapp-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c602sm77716390eec.7.2026.12.08.00.58.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:58:19 -0800 (PST)
From: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org,
 Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <dbarboza@ventanamicro.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH 7/7] tests/functional: add RISC-V RPMI virt guest smoke
Date: Tue,  8 Dec 2026 14:27:44 +0530
Message-ID: <20261208085744.1072270-8-subrahmanya.lingappa@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
References: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: gs2swUfDwCEH_WE3y0VCfVzLzsD-TihW
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17c6ad cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=tZD6s3AVAAAA:8
 a=EUspDBNiAAAA:8 a=b8BcLu6d6gQNBYGB1_oA:9 a=PxkB5W3o20Ba91AHUih5:22
 a=DklORoM8RNzucgFJxVk_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX8wgTQWxwVJMn
 X0k5drfp/ZIm5pQnlHlLawLkBIQpQTXTe/fCWLrgDeJI0iMPrjLphWcI/QG6tSkhN5yrfXrNbhv
 1D9AMdIhjmXtT09FiYbJN+ipQoAyJUM=
X-Proofpoint-GUID: gs2swUfDwCEH_WE3y0VCfVzLzsD-TihW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2azO+AJ17aGp
 czXq4gGn92oRkudkQvUyT3arDh+wDHTf0PNenXtAFeq9QOANdcb5uGMM3spYSM9CvhW3ylIDeq6
 JoV2i9BIO60LOlZmMzKpweLR5WtuiXnsZf7OWcVXHBlQznBpjV4VwByV1fowKYeDBcZGdQl+woY
 4mBMASjP34Om5YV+C9LpFYKASriZNqVuWDtP8y+pjATW00D9TvIs1gHq7uom1tda+1MVt1F9J++
 blNWXFeWb1EbUOdK9Hj9eadllhJMPw3UWkc663pz8/IobqZH7tyVFr1vgd2BhOKgHz5acq99nLQ
 L78zrrr//1ogqk+uNMzEn1iXhpzwc7LxYgYxhpIWeB+HiiVO97L2eM7MU11W3RIrQtmmpBznAVQ
 IUx9XvfbZ4IKxpqtyxgOrS5emotbLhtx/seGPZBvkwoyTLkajbRwoOWcRFIebecYDQqK6ubDhE8
 IA57N0WGN6dIXIR8DAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=subrahmanya.lingappa@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an opt-in RISC-V virt RPMI functional test that boots RPMI-aware
OpenSBI with external Linux/rootfs artifacts. The test is registered in
the thorough suite and skips unless QEMU_TEST_RPMI_OPENSBI,
QEMU_TEST_RPMI_KERNEL and QEMU_TEST_RPMI_ROOTFS are provided.

The guest smoke validates firmware/Linux integration for service
enumeration, HSM CPU start/stop visibility, System Suspend QMP events,
SysMSI interrupt registration after QMP powerdown, CPPC sysfs visibility,
Clock/MM device-tree exposure, optional Logging visibility and SysReset
poweroff.

Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
---
 tests/functional/riscv64/test_rpmi_virt.py | 77 +++++++++++++++++++++-
 1 file changed, 74 insertions(+), 3 deletions(-)

diff --git a/tests/functional/riscv64/test_rpmi_virt.py b/tests/functional/riscv64/test_rpmi_virt.py
index 0b349a1803..6b40f6b0d5 100644
--- a/tests/functional/riscv64/test_rpmi_virt.py
+++ b/tests/functional/riscv64/test_rpmi_virt.py
@@ -42,6 +42,7 @@ class RiscvVirtRpmiGuestTest(QemuSystemTest):
         'https://storage.tuxboot.com/buildroot/20241119/riscv64/rootfs.ext4.zst',
         'aa4736a9872651dfc0d95e709465eedf1134fd19d42b8cb305bfd776f9801004')
     PROMPT = 'root@tuxtest:~#'
+    RPMI_SHMEM_BASE = '10200000'
 
     def _require_path(self, env_name, required=True):
         value = os.getenv(env_name)
@@ -114,8 +115,12 @@ def _expect_rpmi_firmware_and_linux(self):
             'Platform Reboot Device      : rpmi-system-reset',
             'Platform Shutdown Device    : rpmi-system-reset',
             'Platform Suspend Device     : rpmi-system-suspend',
+            'Platform CPPC Device        : rpmi-cppc',
             'Standard SBI Extensions',
             'susp',
+            'mpxy',
+            'riscv-sbi-mpxy-mbox sbi-mpxy-mbox: mailbox registered',
+            'rpmi-sysmsi rpmi-system-msi: 4 system MSIs registered',
             'tuxtest login:',
         ]
         for pattern in patterns:
@@ -158,13 +163,15 @@ def _validate_hsm_boot_start(self, online_cpus):
             'RPMI_LINUX_HSM_START_PASS', 'RPMI_LINUX_HSM_START_FAIL')
 
     def _validate_fdt_service_layout(self):
+        mailbox = f'mailbox@{self.RPMI_SHMEM_BASE}'
+
         self._run_marker_command(
             'base=/sys/firmware/devicetree/base/soc; '
             'if [ -d "$base/sysreset" ] && '
             '[ -d "$base/hsm" ] && [ -d "$base/suspend" ] && '
-            '[ ! -d "$base/mailbox@10200000/sysreset" ] && '
-            '[ ! -d "$base/mailbox@10200000/hsm" ] && '
-            '[ ! -d "$base/mailbox@10200000/suspend" ]; then '
+            f'[ ! -d "$base/{mailbox}/sysreset" ] && '
+            f'[ ! -d "$base/{mailbox}/hsm" ] && '
+            f'[ ! -d "$base/{mailbox}/suspend" ]; then '
             f'{self._marker("RPMI_FDT_SERVICE_SIBLINGS_PASS")}; '
             f'else {self._marker("RPMI_FDT_SERVICE_SIBLINGS_FAIL")}; fi',
             'RPMI_FDT_SERVICE_SIBLINGS_PASS',
@@ -231,6 +238,66 @@ def _validate_system_suspend(self):
             'marker=RPMI_LINUX_WAKEUP; echo ${marker}_PASS',
             'RPMI_LINUX_WAKEUP_PASS')
 
+    def _validate_sysmsi_powerdown_irq(self):
+        self._run_marker_command(
+            'echo RPMI_LINUX_SYSMSI_BEGIN; '
+            'if before=$(awk \'/Poweroff Request/ { found = 1; '
+            'for (i = 2; i <= 5; i++) total += $i; } '
+            'END { if (!found) exit 1; print total }\' /proc/interrupts); then '
+            'echo "$before" > '
+            '/tmp/rpmi-sysmsi-before; '
+            f'{self._marker("RPMI_LINUX_SYSMSI_BEFORE_PASS")}; '
+            f'else {self._marker("RPMI_LINUX_SYSMSI_BEFORE_FAIL")}; fi',
+            'RPMI_LINUX_SYSMSI_BEFORE_PASS',
+            'RPMI_LINUX_SYSMSI_BEFORE_FAIL')
+        self.vm.qmp('system_powerdown')
+        self._run_marker_command(
+            'before=$(cat /tmp/rpmi-sysmsi-before); '
+            'deadline=$(( $(date +%s) + 10 )); '
+            'while :; do '
+            'after=$(awk \'/Poweroff Request/ { found = 1; '
+            'for (i = 2; i <= 5; i++) total += $i; } '
+            'END { if (!found) exit 1; print total }\' /proc/interrupts) || '
+            'after=0; '
+            'if [ "$after" -gt "$before" ]; then '
+            f'{self._marker("RPMI_LINUX_SYSMSI_AFTER_PASS")}; break; fi; '
+            'if [ "$(date +%s)" -ge "$deadline" ]; then '
+            f'{self._marker("RPMI_LINUX_SYSMSI_AFTER_FAIL")}; break; fi; '
+            'sleep 1; '
+            'done',
+            'RPMI_LINUX_SYSMSI_AFTER_PASS',
+            'RPMI_LINUX_SYSMSI_AFTER_FAIL')
+
+    def _validate_cppc_dt(self):
+        self._run_marker_command(
+            'echo RPMI_LINUX_CPPC_BEGIN; '
+            'dt=/sys/firmware/devicetree/base/soc/cppc/compatible; '
+            "if [ -r \"$dt\" ] && tr '\\0' '\\n' < \"$dt\" | "
+            "grep -Fxq 'riscv,rpmi-cppc'; then "
+            f'{self._marker("RPMI_LINUX_CPPC_PASS")}; '
+            f'else {self._marker("RPMI_LINUX_CPPC_FAIL")}; fi',
+            'RPMI_LINUX_CPPC_PASS', 'RPMI_LINUX_CPPC_FAIL')
+
+    def _validate_clock_dt(self):
+        self._run_marker_command(
+            'echo RPMI_LINUX_CLOCK_BEGIN; '
+            'dt=/sys/firmware/devicetree/base/rpmi-clk/compatible; '
+            "if [ -r \"$dt\" ] && tr '\\0' '\\n' < \"$dt\" | "
+            "grep -Fxq 'riscv,rpmi-clock'; then "
+            f'{self._marker("RPMI_LINUX_CLOCK_PASS")}; '
+            f'else {self._marker("RPMI_LINUX_CLOCK_FAIL")}; fi',
+            'RPMI_LINUX_CLOCK_PASS', 'RPMI_LINUX_CLOCK_FAIL')
+
+    def _validate_logging_dt(self):
+        self._run_marker_command(
+            'echo RPMI_LINUX_LOGGING_BEGIN; '
+            'dt=/sys/firmware/devicetree/base/soc/logging/compatible; '
+            "if [ -r \"$dt\" ] && tr '\\0' '\\n' < \"$dt\" | "
+            "grep -Fxq 'riscv,rpmi-logging'; then "
+            f'{self._marker("RPMI_LINUX_LOGGING_PASS")}; '
+            f'else {self._marker("RPMI_LINUX_LOGGING_FAIL")}; fi',
+            'RPMI_LINUX_LOGGING_PASS', 'RPMI_LINUX_LOGGING_FAIL')
+
     def _validate_reset_poweroff(self):
         exec_command(self, 'echo RPMI_LINUX_RESET_POWEROFF_BEGIN; poweroff -f')
         wait_for_console_pattern(self, 'RPMI_LINUX_RESET_POWEROFF_BEGIN')
@@ -248,6 +315,10 @@ def test_linux_guest_service_enumeration(self):
         self._expect_rpmi_firmware_and_linux()
         self._validate_fdt_service_layout()
         self._validate_hsm_boot_start('0-3')
+        self._validate_sysmsi_powerdown_irq()
+        self._validate_cppc_dt()
+        self._validate_clock_dt()
+        self._validate_logging_dt()
 
     def test_linux_guest_hsm_stop(self):
         self._boot_guest(smp=2)
-- 
2.43.0


