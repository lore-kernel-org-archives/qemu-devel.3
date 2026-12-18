Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA11606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGr4vuyt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVZ5kKsl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYeL-0003nH-3D; Fri, 18 Dec 2026 09:09:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeYdh-0003Fp-PA
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:08:53 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeYdg-00080C-0D
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:08:53 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BICSCs61633975
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:08:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 j5O4uxMVD9G14gsVAgs6SIe3S57SPJKLYYxNhjL2eXA=; b=DGr4vuytaj7k60QG
 UulY7+W/XPpRGFS8h/WJqGbrpqKZAA1jAYmVWzVTD1+LuG7O95D4nOeNhB429pHp
 pWGJ481A1RTsea8G9GyMVR5js11QMmapvnvSOejM/GGG1S/YIfPyoX7UQdCak+g7
 WT8S407apa0pd0EEq8BspBbZcFtN/Z1t9vJ9UI6Cz2fLx884KBiAaEM5Umbd2usF
 IKozE3OuJWmLHCB5lrb6nv/OvoGFR0fjjXgMRoiTMSc1YeKv2DvDFnf96agxRlXP
 hJlmrFybLxBEpzVVmWYK/N2ZAIrdRGzDQKSqsuMaAhHMaJqlCdSQzSRPLCTK7fKy
 BX7YHQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3rc6p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:08:50 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7dd81fdcbc9so380755137.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 06:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797602929; x=1798207729; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=j5O4uxMVD9G14gsVAgs6SIe3S57SPJKLYYxNhjL2eXA=;
 b=MVZ5kKslJGhUMINmNRQYK8mhzbm8aJD3VTDdAdZkewzUQPyBiQSikwqL/Euf7hU1Ea
 bcVlsRytUPVSyRuQSJi0d0Lby3/uZUhI06wuvGvv+qSJHjdmnLR86IpfXulgdIqvZ1+B
 wHXvQEQDyQFbtZ+/Jv0AaFiZpk/JcemRT5mFBuoKEMlBModYsGFsYtQSIZNAixzj644k
 aW3g378CMonxoLAeQorsXaIYdLC8sAwpQQ6CodEL+Z3mz0p8PygeDooCgG7v3of4WjYA
 Hsqs9HO7PNId0/koSAJVFRnXC+05NgJqfQrpX4afwXbV2lli8xqB7sxO+U29FJhtIrD4
 8eHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602929; x=1798207729;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j5O4uxMVD9G14gsVAgs6SIe3S57SPJKLYYxNhjL2eXA=;
 b=AtHWWr/ZE28t/rCFa8RE78gThtWICfaEzV2t9DEo8sklaBZOidW89Ht8d6jBFMAZf5
 7+QSKt5g5gIIZFvOaEHsCQzj1imZzZLHjqqxGIkiejI9bNF96ofKZR12zeCjvfvVf8YA
 DZrLImImfQpWurdKp3cLHJZ+G3iR0XjOOYfAd78jyc+5RugnwjXwxxHUHMxPCnjvvBz5
 6unTKTjrHXXutqPMj4wUxqvnhHrfr9Iwxfa08TbyV/Hr7aX4nGW6PkATZp/m9ZRCmvXY
 McikXL96KfMbp5BRKP1gB0VDuWci5gy+rJfbuRoCGJsrGepOuc2ciJ5RdMmS9Kp+l16o
 sevg==
X-Gm-Message-State: AB4q+uE2GoUgWUMYuE7kdW6k7vXNeskCUvQQd687VaZ5d5a+80WV8Z0Q
 j6n+gAm8tce5CTUMTAGgnDBXokiyi9+h7jxEFhnXEracGUfZ960nrnTOqwTzm7dNZdFrsiPZIgc
 pioLjDRzkxPgP6nXvdiqdxwefz5I0g1SC9jK28gaAbAPTw6/XQBZwHouFAjZm/PsyUg==
X-Gm-Gg: AZFdTZeuxecrNTbvIjj17YD1k39aytQMrQPUVu67kyGc+eA+bClP7GYqxZgXPuxMuTi
 RlAPSiELzsY49S4MItsrOPlIgL2SBHwu0eRz8hJ8iZdsorqGOmCobrck2liaXXaVEE3/yv/rVWo
 ZDwnxnJprmeMDaDH/q1ivrX3Zmadl3Opgdoi4Jk09LpbiN9trcSiP82hNmRq6vB4ZZuivWcuiR0
 CrRdWJEHJJ1bOW15Amf4F12YR1qvuROFrVPL/0CFVbgg6tSvFWA+9bCPBQLbztvijS+6/bHnMk1
 A2sQhzImzp1K7GE0RnPV6DZ1ANAs5fLIZy2Rb9VVRh90n8JaT7QU+EzbuIiZjkXkQIUsFFMmVyA
 xmFj65OtjpoFRFzOPpLlGVqAoz2EwzB1rmFf7cZPP9nBAJRfCfOlDW+9+OZg55hS97AKw99Fk4d
 hN4JY50eo9PrOv2rfKIPZ/Qng2
X-Received: by 2002:a05:6102:dc6:b0:7db:b99e:b7db with SMTP id
 ada2fe7eead31-7dd7cfa3104mr876471137.10.1797602929363; 
 Fri, 18 Dec 2026 06:08:49 -0800 (PST)
X-Received: by 2002:a05:6102:dc6:b0:7db:b99e:b7db with SMTP id
 ada2fe7eead31-7dd7cfa3104mr876412137.10.1797602928925; 
 Fri, 18 Dec 2026 06:08:48 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm323669445e9.7.2026.12.18.06.08.47
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 06:08:48 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, Peter Xu <peterx@redhat.com>
Subject: [PATCH 2/4] system/dma: Convert dma_memory_valid() comment to
 kernel-doc
Date: Fri, 18 Dec 2026 15:08:30 +0100
Message-ID: <20261218140832.4251-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218140832.4251-1-philmd@oss.qualcomm.com>
References: <20261218140832.4251-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: hJVHoA0Y_1z7oVJZt-PRFOHFelG4Vv-B
X-Proofpoint-GUID: hJVHoA0Y_1z7oVJZt-PRFOHFelG4Vv-B
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b253e72 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=oHLnPYmXpghhWKcXsB8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXxnL+UYmPE4wX
 LdAgA29wt7EQvFJ4FZWSlq/p6GnkSSVplbW2wW6Pe2UzfMQrlhd2ip58YtSklbR5ptOTAEFNQxY
 l0elJQD3R8DKsE13vH9v9tfHrwoiZnCPbyX6nC7Xzb2MsCo3QnTBZe/H4s4KR/igNCSCe5Xb3Z7
 CHXPPO57VjbrQiBGA0v3c30YGdE0nz6Fx+5CdbngNKozVGufqHd3tQ9MENgFtItrnIrkAdrL6O7
 uX572k6SpdZILfWPCnbSR2mPfQCnuNClR9fodNnv4YqnihIA1sFdJhlXBzLb6Yl+Fu/bbOhoAZq
 f1kng5GW1NfxLhGPYknYIlQu8Opm/oobh695HoeS4XGH6xSKEiGkwwRWbuhaka/qtnKX2SKicdn
 9XyTPkCb/yXd2mEvcOHypvBOan1p9K021otqYcXb29Dob7rWKhQQN+C4q5CONdo19HMvIEiAG0L
 OK2/b/D0niJyC9va5kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX5AwaDTdsEh4s
 gHDjymuC972V7LeVwI+7BSLvHJJpck81szc8beue/fu9VngPQfUsdHD+DVMU7fz7Yr+WoYB4lWm
 NcI8lsOq8BPKI+nOES/HHbuWfr+P/iE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kernel-doc comments are parsed by Sphinx. Convert the plain
comment, reword it slightly and document the arguments.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/system/dma.h | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/include/system/dma.h b/include/system/dma.h
index 82e7ad54374f..0bc7f34ed09b 100644
--- a/include/system/dma.h
+++ b/include/system/dma.h
@@ -66,9 +66,18 @@ static inline void dma_barrier(AddressSpace *as, DMADirection dir)
     smp_mb();
 }
 
-/* Checks that the given range of addresses is valid for DMA.  This is
- * useful for certain cases, but usually you should just use
- * dma_memory_{read,write}() and check for errors */
+/**
+ * dma_memory_valid: Check that an address range is valid for DMA.
+ *
+ * Useful in some cases, but usually use dma_memory_{read,write}() and
+ * check for errors.
+ *
+ * @as: #AddressSpace to be checked
+ * @addr: start address within that address space
+ * @len: length of the range
+ * @dir: indicates the transfer direction
+ * @attrs: memory transaction attributes
+ */
 static inline bool dma_memory_valid(AddressSpace *as,
                                     dma_addr_t addr, dma_addr_t len,
                                     DMADirection dir, MemTxAttrs attrs)
-- 
2.55.0


