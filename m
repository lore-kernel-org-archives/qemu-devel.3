Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E726A606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BH1vjjoI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHL0j2f7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xar1p-0000et-FI; Tue, 08 Dec 2026 03:58:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1e-0000c0-IN
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:21 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1c-0007tV-GI
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:18 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B85eAQB956179
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 08:58:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=YQ3a6YzWin6
 c75gf2k3K48xHDYOP/DcYQ/r/eC9+j/k=; b=BH1vjjoI0meWq8Qfa6vvfirtWJh
 ukO/11dv9E8ll/Ytl0mNc+/ybUVYebGy802iaZx62ZC2FH9S+hRSiJbLX3nQFfbV
 FOriIgowpyKyp8Ge2rAnthUi39sRj2Uf+JhT+Tditi62Gu4s1FIUmOOKML65haeQ
 7nQM+H54cP19styNLLZ1Qoj+/7rx8IPlzJ5ek1luNA2BD9s3V8PaSFXjz6EaQriE
 c/DSwemVveBPeZXjeOyIMJJ/7okHBnBX9b0HV1YUGDfwWvCVO5/3r8kYK91jGHFf
 zevWYLxiBH34YZvkRHquXOTDLYC/foX0zlaYiasL5p2VQJe4s9/Y/j0Ltmw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctbrr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:58:15 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3838b531addso441956eec.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 00:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796720295; x=1797325095; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YQ3a6YzWin6c75gf2k3K48xHDYOP/DcYQ/r/eC9+j/k=;
 b=IHL0j2f7ltH6ZOO4/UoEmiI1amiUuGH6Lvmpw+TPObNmfXFVndFtwuBxOQHNApYtcl
 BB3KPZm7S+ENtujoQUcSUNi2WGFrdJ4cl3GfOpjCGOvQWmOe7E+/yqrBXMG9e+i0Ce8+
 z2A/ajZjJyrFKyWpoWnhngiI1xZVtefV3k0JavAqQOVPO3SlGVQ7LUo6iRx5SxFExJVs
 ARjktOS577kWtAzNk3fXQyKzLFUZE3MmeAOwkfjDa47RbHjtk99efS371ebmWVSGavB8
 fXC4JSQOHfvTJNaA2Oh4eeG6jr1KwS+zKwkIMfcpCtFmN38HFU5DgX2VD5lWYpX1y2Wd
 zrDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720295; x=1797325095;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YQ3a6YzWin6c75gf2k3K48xHDYOP/DcYQ/r/eC9+j/k=;
 b=g1jTPb9qsF471oK7r8z8H5W7p5chzohv2F2/dfU0ZfA+jnZJ8aPn4y2Z6MTrPdfh/O
 74AV/Da+5DI4s84lfcbArvp+Uep/95MOI0BnAbno8xmW6dCjGIdVzYzBNK7JXDFq7A7t
 6Gq+e0ccXaKDpSun8OLCZOgwoz1axQ9NwXPwu6AIhOZm8EU08fRmnGwKrudctohRLjWc
 mO+rKLZEEBTXtYjK+UDxRKJsv247/34rlgrMG0cfzBXxH8UvAXhLlIU/YLFHAjIeDtqb
 ZkgyPBe5jTlhXCeJmPVftPyHM5g4MRduy/D16n9ACI8nPLtbAifoc6i0wdryX0pm44rQ
 ikrw==
X-Gm-Message-State: AB4q+uFWSxXtbw/ox6B2TCEWK2Oufx0NBdccXZ2rN10aj+lpfC8qTgMN
 0hxWJLZF6qULT3NRc7fqpWxt6VjWYetWqfVQNPk4092KU4SF4EZb5+cx0jlHnKQntzSncRQRALy
 rsqQ5HMZzagHYfWCcW/JphslIUOzO6zTLsvESfzri7Bvuq4KZaqINtXdtoeN4uGsfrQ==
X-Gm-Gg: AZFdTZeoLttI1bo2fKlttuI8HD1MbfrqBo2bCdUmzFZD9L8q4hh/Cp+cmDUBqgUveLy
 1oO7cI625y/UsN86DzMtpkrah/qcbJEaRmnUJ+kNnoTCMrP6iiQ+/jIQ9ZKxkifkHJ5izeIYlKY
 2CyjLXJ3dafaeJFLR31ek64apusMM3NOBcPel2PiWhwDKTz3XOgTdJ1Irwcm3tr+gYGGG3MFh7p
 ugzjLL2AlnfOSqOTSejt5H5jnsUZ3w8pq0XX7RjPmgymOukNBbFCdsYHrXmWDCp6tMVGacDhB37
 fTftt0tIzIaGP83f3Bv4I6GO9lMEZsp08KqMzc645VYBuwH9tXPokCYr+Sc6yV60Zz6MYT+/IFY
 WAJyRtS0IX9ZyM/tM7I6gQ3QYMQc+OaUlkbpIm8DiGrvQ6DOrRsu9/qOulHSuapl9rj4fkpteAK
 oVhDHskMLpiUae4DLYIuhmNn6c7cuCf5VSu0lck5ixE1uAsa655hRLVqlOnuPsurWWW1h6PjYaq
 tPMmBXmZ1YuzbPslpp/R5a3RsZq7A/n8PKMy7lIL0mWbMBVFeq3G1NoymwNSHjqlg==
X-Received: by 2002:a05:693c:41db:20b0:384:cea9:a109 with SMTP id
 5a478bee46e88-387604622f5mr16052410eec.0.1796720294298; 
 Tue, 08 Dec 2026 00:58:14 -0800 (PST)
X-Received: by 2002:a05:693c:41db:20b0:384:cea9:a109 with SMTP id
 5a478bee46e88-387604622f5mr16052346eec.0.1796720293426; 
 Tue, 08 Dec 2026 00:58:13 -0800 (PST)
Received: from hu-slingapp-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c602sm77716390eec.7.2026.12.08.00.58.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:58:13 -0800 (PST)
From: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org,
 Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@linaro.org>
Subject: [PATCH 5/7] docs/system/riscv: document virt RPMI support
Date: Tue,  8 Dec 2026 14:27:42 +0530
Message-ID: <20261208085744.1072270-6-subrahmanya.lingappa@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
References: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17c6a7 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=V1jnuoLLAAAA:20
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=vvdodEX_BIl5Vb8b-nwA:9
 a=PxkB5W3o20Ba91AHUih5:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: HSAszL_55aN4Zn5-AjFQKouPKsvEIPDj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX9NtaECl+cfsw
 dxMxZxSREjbyTdhgmScu/AMU9Y2HKn8ptHp4Je7auMuSpwLFPBFA43Vf4Xqq+FF6ySgsak02VIe
 YCqcuTUEam3f4kozxtDJt0XQhCfMroIGYklf7jY0xx5r5jyTRfWYC7mKNsD+6ewI8l6UuIxv3KC
 3BO6fe8YQnDZr2izmapZdugM06/OagjW4QX6DJSyk2D2NL2giuyWsft57L5YUQOf+i1KNl4liUw
 DFuzPMwrJM8TmxdXauTCZsjUgsFenS3s+Pfpuw7irEPBM78Tg1iV/5XhdYrJkq/xIYS/zYZbuOP
 1G3tW+xl+QFU5TWCT+9nUUQaRKLH+eWFkHbazXkA7evD41Navtt51u9lDaqx/hNkBvMAayacMzw
 5d7B9stvkB8A3rSPNwh9E0Dduz0+aYtG8v4apMPgOk9FovDuz64d721dNliYn06ZyBYSnKI/LiO
 geNLLvrISk4Mcnt2mSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXzcjL18OOxxWO
 BXsXicmLN3j9xQVlP+uIs8+jIrydKmkMQOgibw2T6T67USRlhEOaMYRalFp8qqtK/aIyIxNImci
 /LAlR4HfygEJQ2UaFLjaJTR4VK0EppQ=
X-Proofpoint-GUID: HSAszL_55aN4Zn5-AjFQKouPKsvEIPDj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the RISC-V virt RPMI machine option, supported service groups,
FDT policy, TCG-only policy, and guest smoke flow.

The updated text describes QEMU-visible RPMI behavior without using
firmware-internal SBI MPXY terminology or a distribution-specific rootfs
example.

Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
---
 docs/system/riscv/virt.rst | 43 +++++++++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/docs/system/riscv/virt.rst b/docs/system/riscv/virt.rst
index 5b48ca0ccb..39d78286af 100644
--- a/docs/system/riscv/virt.rst
+++ b/docs/system/riscv/virt.rst
@@ -21,6 +21,7 @@ The ``virt`` machine supports the following devices:
 * 1 SiFive Test device
 * 8 virtio-mmio transport devices
 * 1 generic PCIe host bridge
+* Optional RISC-V RPMI shared-memory transport
 * The fw_cfg device that allows a guest to obtain data from QEMU
 
 The hypervisor extension has been enabled for the default CPU, so virtual
@@ -154,13 +155,13 @@ The following machine-specific options are supported:
   Enables the RISC-V RPMI shared-memory transport. This option defaults to
   "off", is TCG-only, and is available only when QEMU is built with librpmi
   support. This support targets the RISC-V Platform Management Interface
-  (RPMI) Specification v1.0 Ratified (`RPMI v1.0 specification`_). The initial
-  ``virt`` implementation exposes RPMI system reset, system suspend, and HSM
-  service groups. System reset can request shutdown or cold reboot through
-  RPMI. HSM uses the ``virt`` hart IDs and supports hart discovery, status,
-  start, stop, and suspend commands. System suspend uses QEMU's suspend and
-  wakeup path. Migration is currently blocked while RPMI transport and service
-  VMState support is being designed.
+  (RPMI) Specification v1.0 Ratified (`RPMI v1.0 specification`_). The
+  ``virt`` implementation exposes RPMI system reset, system suspend, HSM,
+  CPPC, and clock service groups. System reset can request shutdown or cold
+  reboot through RPMI. HSM uses the ``virt`` hart IDs and supports hart
+  discovery, status, start, stop, and suspend commands across all configured
+  sockets through one SoC-wide RPMI transport. System suspend uses QEMU's
+  suspend and wakeup path.
 
   The build dependency is provided by `librpmi`_. QEMU requires librpmi 1.0.0
   or newer. If the host distribution does not provide a librpmi development
@@ -181,6 +182,19 @@ The following machine-specific options are supported:
   ``make rpm-pkg``. After installing librpmi, configure QEMU with
   ``--enable-librpmi`` or ``-Dlibrpmi=enabled``.
 
+  CPPC exposes fixed virtual performance capability values and a fast-channel
+  shared-memory region for guest-visible feedback counters. These values are
+  synthetic and do not model host CPU frequency scaling. When
+  ``aia=aplic-imsic`` is selected, ``virt`` also exposes the RPMI System MSI
+  service. System MSI targets are accepted only inside the S-mode IMSIC MMIO
+  window. QEMU ``system_powerdown``, ``system_reset``, and system suspend
+  inject the shutdown, reboot, and suspend System MSIs respectively when
+  enabled by the guest. The clock service exposes a synthetic RPMI clock table
+  for firmware compatibility. Migration is currently blocked while RPMI
+  transport and service VMState support is being designed. RPMI logging is
+  exposed when QEMU is built with a librpmi version that provides the logging
+  service group API.
+
 .. _RPMI v1.0 specification: https://github.com/riscv-non-isa/riscv-rpmi/releases/download/v1.0/riscv-rpmi.pdf
 .. _librpmi: https://github.com/riscv-software-src/librpmi
 
@@ -203,21 +217,24 @@ RPMI firmware and guest smoke
 -----------------------------
 
 A firmware-level RPMI smoke test can be run with OpenSBI, a Linux kernel, and a
-RISC-V disk image:
+RISC-V disk image. The example below enables the full ``virt`` RPMI topology,
+including System MSI through AIA IMSIC:
 
 .. code-block:: bash
 
   $ qemu-system-riscv64 \
-      -machine virt,rpmi=on \
+      -machine virt,rpmi=on,aia=aplic-imsic \
       -cpu rv64 -smp 4 -m 4G -nographic \
       -bios /path/to/fw_jump.bin \
       -kernel /path/to/Image \
       -append "root=/dev/vda rw console=ttyS0 earlycon=sbi" \
       -drive file=/path/to/rootfs.img,format=raw,if=virtio,snapshot=on
 
-The OpenSBI banner should report RPMI-backed HSM and system suspend support.
-After the guest reaches a shell, normal guest reboot/poweroff commands exercise
-the RPMI system reset path.
+The OpenSBI banner should report RPMI-backed HSM, system suspend, and CPPC
+support. After the guest reaches a shell, use guest-side RPMI/SBI probes to
+validate service groups, for example checking ``dmesg`` for RPMI/SBI messages,
+reading CPPC sysfs entries when the guest kernel exposes them, and issuing
+normal guest reboot/poweroff commands to exercise RPMI system reset paths.
 
 The functional RPMI test requires an OpenSBI ``fw_jump.bin`` built with the
 RPMI mailbox, HSM, reset and suspend drivers. For example, the following
@@ -247,6 +264,8 @@ for the RPMI transport or service groups. The ``virt`` machine uses the
 ``riscv,rpmi-shmem-mbox`` shared-memory mailbox node plus sibling service nodes
 with ``riscv,rpmi-*`` compatible strings. Each service node references the
 mailbox with an ``mboxes`` property containing the RPMI service-group ID.
+Services that require an RPMI channel identifier record that identifier in the
+corresponding service node.
 
 Running Linux kernel
 --------------------
-- 
2.43.0


