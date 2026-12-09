Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06666606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rn7LHowK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMa/Bthx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbD2O-0002MS-7a; Wed, 09 Dec 2026 03:28:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbD2M-0002MG-Bu
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 03:28:30 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbD2K-0007Dt-26
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 03:28:30 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B97aG7Y1467387
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 08:28:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nJV+toUrIio3N3CQAjW0jwf8eQKPFw8hK1sdAHfptMA=; b=Rn7LHowK9JbZpWRE
 IE/T1auWZeHiWNLnajzF1NjYbY1Ud8qVYCJAtF/YZlIkM0TmJ2AmIZpkjyzOsLmD
 DNKpv1zUJdIGQoX3mJZHxw8KAOAUhABNmkn+dFueDs5z+CePN+8NxRKMJYXn6dS3
 KeeSvlnEsdAEYlzw5H+6JqgNu9hk4zjI2hEOp5GL2PPSCHw0ITRxakrU7+HHkhRx
 RejvpWalDoKfyE13io6LTCsYS8d0kIBhEJBjvSJ26Hl8eIGFi8otXjFj+aofor/h
 8jFYdtcaSGcHCIzxcphM6GAiUAzvb53OuouaV1AzbdvftxskJRkllB+hGIkdsMq+
 PePBNg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jereraegy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 08:28:25 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921d248bf3eso10604706d6.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 00:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796804905; x=1797409705; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:references:to
 :from:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nJV+toUrIio3N3CQAjW0jwf8eQKPFw8hK1sdAHfptMA=;
 b=aMa/Bthxvm5AZCYBpAHcauo5gpTlFhacJZjBFPYanv4XYeZuY7pFBJQOqUis84IRPb
 rCtNfbMg0O/SqcnFImsAJKa8KnaURBSEZHqFZ+Dh9A1T4nmeGl48qH9O9gTU8uRYMcnu
 AxvZml86+BcisnAl06Vjq4oKK+/O/o+Q/UIUkccpLx3Cg3jP/heWX9umsAKUgz0MTTLg
 H40Cc96EBeXCEOeEIu/ZRQUa2JfC0fwQUO8Fk5FLwjS9dORlq3DiJXvrCMiDEa7Kr1p5
 +OGW8PHS7G6GHbTqhopOP8J07A5dA7EdNT58r5rk3uHwsGNQckzuX/RAUD6wKVpZBszx
 sbcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796804905; x=1797409705;
 h=content-transfer-encoding:content-type:in-reply-to:references:to
 :from:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nJV+toUrIio3N3CQAjW0jwf8eQKPFw8hK1sdAHfptMA=;
 b=2b4bD2jhYxkuE3nAAu79mm6Ur9Jh+uaNdSZ6tP27Dq2PByDZttChR2znjb6aJooxqJ
 y9hEWBPfgBc0YlOLzK5f/ZCjKOmKVnc7rzWDZhiSjznMutyqfX7WH0YzRy5Ea5nQcw5a
 vIEOXmMO/iBoeKfAZflfcR4qJ1E8+0PPob5TVxf0YEVk3kPTuRBTPGRHtxpZWycEAdyM
 cqEV6Y9nc2jsbgQYiP2TSuzVt5WTgtpuCo425W7lflw1lXr3hTHIW2hUfpnCQyCnihzX
 VZLKPPos7gyIey1Nh3CM4bUtsPPgcVpjKs/Hqgk5uzo9K5mXoUd4Vvas/f9/Jk6ybbL5
 SWcA==
X-Forwarded-Encrypted: i=1;
 AL+hErFQhvwlLuWueofQDr0livQ453fnJu1w1N5QFz1SGYNVggaR/7aGbQ2hdBa8aA2gto3+GGsKFLqL7d95@nongnu.org
X-Gm-Message-State: APuU4Z/b99IyvH1bAgstET2TMTz0czmdBfaS+zpypz2r2By3RYTLJjTM
 kBGptRjTx9dnB2E614I06A/GlHLvPniLpfmTuLjXMr/ryPBy1KmOvEHudZQUzv8JCm42PnMvu1+
 P4LBpaM4cGa91T/PDs89Y6x1Puf3mfIkLiwwQMwmiR2S1MRgmwdXeSq3jSw==
X-Gm-Gg: AZFdTZcVtssTdpjB00tK0T7whgWTjU3++/nkdAmZ/hWgNQRIVLGKkltqV3eSlqXwMRx
 7uTxLzyfi9Zh9eRIJzfc6uXyXAdo/8nid2OC9Y6Gs6lLuX87TG4J3rss8yV6shSu6d3IpzqicAw
 BUB/OO7K2zufdjHjcz/q0ggIaqIoEuaZy73s6egBfrLr4gHu3ilCTpij0HxmL2cha/1EbSEEccf
 rkLWk4eIlUS6GKjW0oCPhzWfpQG+yunYEktTWOKx/sfCx8CubKhSSVTdu5dkmc2vxfnbOmzpmQt
 ds/GuQeze9duVeJBjlopbrF9EtYKtA2YseaGkryzEB2YlYK5rHM45ewGrGKXPTiJNrJ9Jh19INb
 OUvMh9sg027ohorKmCgfSCf2ryIZvL64CQPXXAhNbG48uLq2aL4d7fx1vqj+Za5fJIVwdR+h4vB
 bJ1E+5pw==
X-Received: by 2002:a05:622a:2506:b0:55d:3122:d2d2 with SMTP id
 d75a77b69052e-55e7d8ca431mr22434821cf.2.1796804904649; 
 Wed, 09 Dec 2026 00:28:24 -0800 (PST)
X-Received: by 2002:a05:622a:2506:b0:55d:3122:d2d2 with SMTP id
 d75a77b69052e-55e7d8ca431mr22434561cf.2.1796804903897; 
 Wed, 09 Dec 2026 00:28:23 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d3ee9dsm19255825e9.2.2026.12.09.00.28.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 00:28:23 -0800 (PST)
Message-ID: <da9bc351-09f6-461a-9534-f772e90bf96b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:28:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pcie: block DMA access to ECAM
Content-Language: en-US
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
References: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
 <389ac7d1-a89f-47d5-a463-c2f8f994828e@oss.qualcomm.com>
In-Reply-To: <389ac7d1-a89f-47d5-a463-c2f8f994828e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX5CkYxgl+G7hi
 YLy8sSJjKf/0kdICv/rj9EzxsxiiAZ5iqfTW77XiAUmL6vDIdGmIFkqqRjJ9mEUt0/wve2LX3C3
 hEZAwldxMOmSAgS1D57O4yFmm6JuVh+3g7F9Aj+4a+NxnUzR2JpC9bYZh/x0YwrGHJ0ZKB0jjnq
 1T//HfdZddSte85CbNEl35BITG+7KwX5qkj0BiEuUAtoGLAAk0RxMzP2CGNXk/JJ78uBq2UEvWi
 4A5LkVWkJ3Z3SAIBinUYo4vC/PNNVvjNHcw7alLUz1Qh0zuLfUif4FaKHdLmINTXwCUvA+Za6Jv
 ys2FG8kmz23NLDKwOUAke8iOkVPNhoOEFMqsKN0bzW3im1i7Y3FSn1OUotaXQYShf21hoKcxhnM
 jaWlQLW3Jdh5d6RSVpjVOZGZ2Tq3Exjzqp+Jlu03cpeZCWrBvaZHxjy7T/ZyLDMuORky2k88jZR
 CX2owx6ldCsjR+lTLMA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX+eAmKsoP9cNi
 QSOoLwKRzcZ50IrtjIH0x0MlkUjZlhtuX08v1A3b5P3pRsdjZqPDrCI3MFF4+x3+Aou6uUy5Q12
 IV/vdQFowmdeeMLpyBRsYWflPKO76QY=
X-Proofpoint-ORIG-GUID: H9G0A8oM3gL-UC1KT_20eeAl52Jgeuu8
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b191129 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8
 a=xWGEkwlGy88rY1u57coA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: H9G0A8oM3gL-UC1KT_20eeAl52Jgeuu8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090030
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/12/26 19:24, Philippe Mathieu-DaudÃ© wrote:
> Hi Michael,
> 
> On 8/12/26 18:40, Michael S. Tsirkin wrote:
>> PCIe devices normally should not be able to target the ECAM with DMA:
>> the PCI express spec says things like (emphasis mine):
>>      For those systems that implement the ECAM, the PCI Express Host
>>      Bridge is required to translate the memory-mapped PCI Express
>>      Configuration Space *accesses from the host processor* to PCI 
>> Express
>>      configuration transactions.
>>
>> But in QEMU, the ECAM is just MMIO, and QEMU is using same access rules
>> for devices as for the CPU (esp when no IOMMU).  Thus, any device that
>> can issue a memory access can corrupt PCI config, triggering things like
>> reset,hotplug etc which we never envisioned to be device-triggerable.
>>
>> To fix, add is_dma flag to MemTxAttrs, make DMA helpers set it, and
>> make ECAM reject it.  This way, device accesses to ECAM fail like they
>> do on real hardware.
>>
>> Fixes: a9f49946113 ("pcie_host: pcie_host: introduce pcie_host to 
>> handle MMIO for pcie extended config space")
> 
> Commit a9f499461132 is "pci: pcie host and mmcfg support".
> 
>> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> 
> Resolves:
> 
>> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5140
> 
> Resolves:
> 
>> CVE: CVE-2026-144214
> 
> Fixes:?
> 
> Cc: qemu-stable@nongnu.org?
> 
>> AI-used-for: code
>> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
>> ---
>>   include/exec/memattrs.h | 2 ++
>>   include/system/dma.h    | 1 +
>>   hw/pci/pcie_host.c      | 8 ++++++++
>>   3 files changed, 11 insertions(+)


> - What about MSIX?
> 
> pci_msi_trigger -> address_space_stl_le
> 
> - A vring can be placed over ECAM, so the virtio_*_cached()
> helpers also reach this path.
> 
> - Some devices with own DMA AddressSpace, for example the GIC ITS,
> guest can map the ITS device table in ECAM, see:
> 
> its_writel() -> extract_table_params() s->dt.base_addr = ECAM
> 
> then a ITS MAPD command triggers:
> 
> process_mapd() -> update_dte() -> address_space_stq_le()
> using previously configured ECAM address via table_entry_addr(),
> attrs.is_dma is not set and pcie_mmcfg_accepts() passes, and
> pcie_mmcfg_data_write() is reached.

FWIW LLM confirmed that path with a QTest (I wrote the
patch description myself):

-- >8 --
Author: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Date:   Wed Dec 9 09:19:44 2026 +0100

     tests/qtest: Reproduce ITS MAPD DMA into ECAM path

     GICv3 ITS table accesses use address_space_*() with
     MEMTXATTRS_UNSPECIFIED, so they are not tagged by the
     DMA helpers and can still reach ECAM.

     Add a test placing the ITS device table in the ECAM
     window and check that a MAPD command completes.

     AI-used-for: test
     Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

diff --git a/tests/qtest/arm-gicv3-its-dma-test.c 
b/tests/qtest/arm-gicv3-its-dma-test.c
new file mode 100644
index 000000000000..4422e99f10df
--- /dev/null
+++ b/tests/qtest/arm-gicv3-its-dma-test.c
@@ -0,0 +1,67 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * QTest for the ITS device-table DMA path into PCIe ECAM.
+ */
+
+#include "qemu/osdep.h"
+#include "libqtest.h"
+
+#define ITS_BASE    0x08080000
+#define ITS_CTLR    (ITS_BASE + 0x000)
+#define ITS_CBASER  (ITS_BASE + 0x080)
+#define ITS_CWRITER (ITS_BASE + 0x088)
+#define ITS_CREADR  (ITS_BASE + 0x090)
+#define ITS_BASER0  (ITS_BASE + 0x100)
+
+#define CQ_BASE     0x40000000
+#define ECAM_BASE   0x3f000000
+#define DT_BASE     (ECAM_BASE + 0x200000) /* pcie.0:02.0 */
+
+static void test_its_mapd_ecam(void)
+{
+    QTestState *qts;
+    uint32_t creadr;
+
+    if (!qtest_has_machine("virt")) {
+        g_test_skip("virt machine not available");
+        return;
+    }
+    if (!qtest_has_device("arm-gicv3-its")) {
+        g_test_skip("TCG ITS not available");
+        return;
+    }
+
+    qts = qtest_init("-machine virt,gic-version=3,its=on,highmem-ecam=off "
+                     "-accel tcg -smp 1 -m 512 -display none");
+    qtest_qmp_device_add(qts, "pcie-root-port", "rp0",
+                         "{'bus': 'pcie.0', 'port': 0x8, 'chassis': 1, "
+                         "'addr': 2}");
+    qtest_qmp_device_add(qts, "pci-testdev", "dev0",
+                         "{'bus': 'rp0', 'addr': 1}");
+
+    /* One MAPD command: DeVID 0, size 0, valid DTE with ITT address 0. */
+    qtest_writeq(qts, CQ_BASE + 0x00, 0x0000000800000008ULL);
+    qtest_writeq(qts, CQ_BASE + 0x08, 0);
+    qtest_writeq(qts, CQ_BASE + 0x10, 0x8000000000000000ULL);
+    qtest_writeq(qts, CQ_BASE + 0x18, 0);
+
+    /* Command queue and device table.  The latter is inside ECAM. */
+    qtest_writel(qts, ITS_CBASER, CQ_BASE | 1);
+    qtest_writel(qts, ITS_CBASER + 4, 1U << 31);
+    qtest_writeq(qts, ITS_BASER0, 0xf907000000100002ULL);
+    qtest_writel(qts, ITS_CTLR, 1);
+
+    /* Starting the command queue makes the ITS DMA the DTE into ECAM. */
+    qtest_writeq(qts, ITS_CWRITER, 1 << 5);
+    creadr = qtest_readl(qts, ITS_CREADR);
+    g_assert_cmphex(creadr, ==, 1 << 5);
+
+    qtest_quit(qts);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+    qtest_add_func("/arm/gicv3-its/dma-to-ecam", test_its_mapd_ecam);
+    return g_test_run();
+}
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 6e2938d913ef..ed01a813d64b 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -304,6 +304,7 @@ qtests_aarch64 = \
    ['arm-cpu-features',
     'numa-test',
     'boot-serial-test',
+   'arm-gicv3-its-dma-test',
     'migration-test']

  qtests_s390x = \
---

> 
> GIC redistributor pending-table looks similar to that pattern.
> 
> I suppose we can find such path in other devices with own DMA AS
> commonly used by SoC models.
> 
> I haven't looked at the map/unmap path, worth auditing before
> marking the CVE as fixed IMHO.
> 
> Regards,
> 
> Phil.
> 


