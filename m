Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBACE606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Chc4TXpz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUX1yf4G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAif-000086-8h; Thu, 03 Dec 2026 12:35:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhr-000800-BE
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:57 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAho-0007wc-9Y
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:55 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmfZl2625449
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=G0EDZOCLsGc
 8x9iQMQctvX8Iux71Aks5MlRPCAasE/4=; b=Chc4TXpzJVJXE5jebjnug8fLAUX
 p+xP8HOFefGJNYV5+3jFBM5b9Z7wZyw7hkuxlPL53HiYXB5G5xkYNAEeUu7AlsNO
 jITWFFwgUOLPAv/Y3+XQri5XzUANEjXiuHwyec/HtomqR/38d7vVJmdrfPzkwxOg
 Iy+7dWd+2DWcjAnQiUEXeWAujFzgkVuAqXGyerftZ5Pgjk1ARMfHrxoeRw00YGR9
 0HC3EAXRGbuJEz857eIirMIhXOjpjeD5mwMw6fICRyqUpyIvllce3gpx+CiAfmm6
 aGjldhoEnJmciC0BPgemeO2T31xiKzZkZ1AI/D6CyJje+KjsM4ikhdtRtRQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2as8q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:34:46 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-341eff9e381so21829841eec.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319286; x=1796924086; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G0EDZOCLsGc8x9iQMQctvX8Iux71Aks5MlRPCAasE/4=;
 b=EUX1yf4GHEmLGfx+NrwhqFlTTcYVr+JARL9uAl0+NKj5cXsYwAUP7ONQ3XnY/yvZOe
 5lMtYbAkibvam9FbJiQGHD9CNHCjyLxVf9cgQaRwAvJFHT1AVsbLSNwa+ZZx+pmwZtaB
 DP4g9KG/tAhakzgmUmthL+7fX3c4oddfGp8bKwPg7IudD2y0RuLgnKTFPNZCOlKnMsab
 1/KQvh4rT+A67QsmQAsvJEFfiSq+jilcnoVTwMkmyn3XUk1+aJ/0T0DAI6a/jWyy7vjt
 t24FmGfNmMvVU8EQgj4xxJvlALseCo86OFfvz0G9xQEkfw6aI4lkKEhvNfrzxjXDHKFF
 o01Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319286; x=1796924086;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=G0EDZOCLsGc8x9iQMQctvX8Iux71Aks5MlRPCAasE/4=;
 b=PYDP/7k3BbkkY/mF8eSIDWC/u/4qsbVrOuk5gLNNy8qJywVZbZUZpMjwCqsKibVVY5
 wsV45vvEyWPaDZRIYWhlwMXat40iuBsouLd5WRMQ0dKth7k4Gbi2UZ4cHZR5x2pavns/
 YsYUE3LII3WkpSNR4DzS1ucJhm29p0A0HDPEDSPyy+vnUuci8TWw9VPmIGhX3yjUO60e
 aWyoWuHaTMI7SihzHNVYTowCD0j4DlEgOkEux79T0r/BJzMmJXz8+mVRpfV5Ub0RwMcQ
 8wmH0h1SmBJO0iUCO3gXFMSLYIFTvvZBnniQ9sBGPHxrPRNfMkCIBVr+qPEl4MGMF50v
 qVGw==
X-Gm-Message-State: APuU4Z86FK+nwweWGdJ3VAXGZUSGbWk4cU/2KsLMvmmw2j7WZDgfsanD
 GDerXPDDvFmAG1duM4ghDNys26B7MRIBbB3wKNqWLZbI6ZnsnwnUOOs7zvDBTI8RxVVbefcuA++
 LXyIFn+ULdMR2gbMgFBMvxWH0jPz02tUc8RxoAVQnj2IpDMtmjq9OIa2+PqsR/kjzog==
X-Gm-Gg: AZFdTZf7AtB6vpD79oEdXGG7aNUuERf5frLNncyIfzI8YzSIDfOSCmfhpH8PqOVitb6
 dMz4Ieo8or6ww1eUnyuU75TxSdCukg94cVwA5D4T8enzMtFjFyheW4MTBkEhxUUoeKkOYL6tuLb
 UJR1VcRbv8Is3EO5Voeax5Tr/L8+S5Bofs/WfVIAF2yL4/AeVqHiRwT5brefZ02k1okbJ7+l5F5
 LnCl1GI38RhScHHMlVSR1o9T5J9Z2Z+tnbqGhZJZEdk3YsD649UBOOqOgHTmBJ8OOwTOPAJReLv
 IW4R2AU1b7WaDw4x5BAWRtd3cG1E+0vJ5wpEVfKLu7dYK/jah3ijZyMUXAk9VUo3akadrs8HJ+7
 f6uHW/2odl6k+wM21Ow3eDq+/MTbyRHIKixC5qiWMTFfL+jI28fJNFpAaWZaAHh83b2epN5j8ym
 wxF7nO+levuAUWxasVI0cJNqDM8DsK2oBRrEJ2790m4Xglfop6qLVO+aWj9oh1
X-Received: by 2002:a05:7301:42a:b0:387:1643:3897 with SMTP id
 5a478bee46e88-3871643391dmr12692276eec.21.1796319286171; 
 Thu, 03 Dec 2026 09:34:46 -0800 (PST)
X-Received: by 2002:a05:7301:42a:b0:387:1643:3897 with SMTP id
 5a478bee46e88-3871643391dmr12692229eec.21.1796319285293; 
 Thu, 03 Dec 2026 09:34:45 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:45 -0800 (PST)
From: Sunil V L <sunilvl@oss.qualcomm.com>
To: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>
Subject: [PATCH v3 5/6] docs/system/riscv/virt: Document smp-cache usage
Date: Thu,  3 Dec 2026 23:03:57 +0530
Message-ID: <20261203173358.992632-7-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX9qyJroSWpCCo
 dwB5N1RDlWJO65LpkWu4OM/8kiGT4pQELAH5ByXDGZYF+6awxJoIZLaQzr3cVBAh0dgV0HX4e/u
 R+JCSNU/MEspmvGE1jB1UcDV+TV7JLwTeBfPwJLGiTRgbsCenUeP3O0oO14KgNUx+KlwFFC7zYL
 MuJImG5Z4uKzjmt6/kSh8M8tb4s6IfacQAffoJJ1d/Frptr1qk/q3dtuYADZ+Bqh+wwQuBLd7IT
 gGvrdU5Vx8gSfR5Eea1+knmNfiZznEjNcALlKOCAJea8QQzRwTpsK7DrOs/uOk3q2UCgNOGPlzi
 iZZKra10afr1mbnQkK3KFUPBn+v4Fxc3v1FpyvC7HnL8rONHUrE0BF+P1vXEbe46gfpaTOWrHrN
 R7x+qS7JFo+VBJci5/TPki67m18h/l0lZxZN/pQV/5uzNZdwnDmPW2/xgJNsw07+APgITJu4BC5
 TaJ7Er4KTwgx/XZlzeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX7pdsrOTX/q5G
 t3GtCthebqZyd7Sk3cpzR39aW70FZVnPYF9tggEYE312uJn9qn7twZshmEDHnhwbXJ8lRbG+JV1
 2C8S801hHAngaHgnr8FXZ5G1SlhfOSc=
X-Proofpoint-ORIG-GUID: Xyt736-bi3UZl-xIcD79vQA7GKq5Z_6x
X-Proofpoint-GUID: Xyt736-bi3UZl-xIcD79vQA7GKq5Z_6x
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11a836 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=0hhQLLGXWTlxi0h0b8gA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunilvl@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Explain how to configure cache topology on the virt machine.

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
---
 docs/system/riscv/virt.rst | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/docs/system/riscv/virt.rst b/docs/system/riscv/virt.rst
index 3c87246891a6..18b022524e3c 100644
--- a/docs/system/riscv/virt.rst
+++ b/docs/system/riscv/virt.rst
@@ -257,3 +257,33 @@ Then launch QEMU with some additional arguments to link a TPM device to the back
 
 The TPM device can be seen in the memory tree and the generated device
 tree and should be accessible from the guest software.
+
+SMP cache topology
+------------------
+
+The ``virt`` machine accepts ``smp-cache`` properties to describe which CPUs
+share each cache. Set a cache and its sharing topology using the same index:
+
+.. code-block:: text
+
+  smp-cache.<index>.cache=<cache>
+  smp-cache.<index>.topology=<topology>
+
+The ``cache`` value can be ``l1d`` (L1 data), ``l1i`` (L1 instruction),
+``l2`` (unified L2), or ``l3`` (unified L3). The ``topology`` value identifies
+the CPU topology level whose CPUs share that cache. For ``virt``, use
+``core``, ``cluster``, or ``socket`` as appropriate to the ``-smp``
+configuration. Thread level cache topology is not currently accepted.
+
+These properties describe cache sharing; they do not set cache size or
+geometry. The selected CPU model must provide cache descriptors for the
+cache details to appear in the ACPI PPTT.
+
+For example, this configures separate L1 data and instruction caches per
+core, and a unified L2 cache shared by the cores in each cluster:
+
+.. code-block:: bash
+
+  $ qemu-system-riscv64 \
+      -machine virt,acpi=on,smp-cache.0.cache=l1d,smp-cache.0.topology=core,smp-cache.1.cache=l1i,smp-cache.1.topology=core,smp-cache.2.cache=l2,smp-cache.2.topology=cluster \
+      -smp 8,sockets=1,clusters=2,cores=4
-- 
2.43.0


