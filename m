Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABD8606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NrJzNH1I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Up9o0AA2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYeL-0003mf-3B; Fri, 18 Dec 2026 09:09:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeYdq-0003P8-Gq
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:09:07 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeYdo-000815-I6
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:09:02 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfthT2436781
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:08:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 I0MZJ3PP8KDQ2/S59WCtcCjUfPtEwzwRADk7yJ6HGug=; b=NrJzNH1It2wsO0P5
 +RVS2YodUNHqdEnxCow8VGs3IUoqu0+8rn3QHhLniKupBmyuqd9PaPEmM1f+Yx91
 OrhHFHY28YUTZud1rDvsfZS3zuektrc4vqxy5sEffSVFzo54B2z/50OgGMkBqRd0
 2JdcB946Aq+La7e3TMcIaRqPehXqFAp3VCTH9ltGOFAww9aX7tzF6jHTyP3HXeRu
 0oy1jqYoPUX64Op8Mq6cBYKeEbnV3OWVmooH8X5Jl88V8RyyHwCu5K2+jbGDVjpX
 UsKruaxqiWD4B7SsRLbylmE8KcMBr3yPf4Slm718XoQCX8F8nxdbqAu8NDBsrN/n
 c1FYJg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2yka-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:08:59 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9a182a840abso253748241.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 06:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797602938; x=1798207738; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=I0MZJ3PP8KDQ2/S59WCtcCjUfPtEwzwRADk7yJ6HGug=;
 b=Up9o0AA2ZKA1dztn2Whxa8x4kDZhhuDysXHk9hwJFML8znX0viN+IgiNn1M3aKRzvO
 gkaEekEa1y6Kk4osUueze23Bt8hepdfxAJpgOJdLK5l1Vo7SzfaudiNwHb3BTsJJt+HO
 4YU1VdibMYhSZJ8FTPFjqfs2SL+SnvN1O6GWPU3tPD4GaMVq8yA6Bl73RzdLWS3QhMjQ
 hQDS81e9ydNgRovNw7432H8fBy0UOgnREJBL9fTky6mOS5/5s436Qkvhdahy1Z1sR5L4
 FNdEkganFdGis7ei0VnwhbGzPCIQ7v7DNU6lSwjokj07FUWgqI9bWfczI1/BuE/nS3Fm
 A8kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602938; x=1798207738;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=I0MZJ3PP8KDQ2/S59WCtcCjUfPtEwzwRADk7yJ6HGug=;
 b=CUkEpdgNYWo8h7Ki7N8EgXm81dZIGwbzekfIkRCumUCa6lgwgwUBShcRM4UPuCCenR
 zC22qpBEV0zDJtZF7udRgX3M9J3XLwUvj6tfBcRbVIAw3MZdk7pAyVzPs9QPgLpMVRam
 bYLqYGHDWIB+NYBTAM/13dG2M49qmaIhI9lJZdTJPJeCcBZYBaegVV2tDejE0kkFr5jY
 3JF1UDEMRcpjNn4eGSDn8NiZIKETPrzY8LCs+4qiN1qYyRdtM1Wuw0eKo0RNbYZKDSdD
 FPWLMnwPmJLEUCbNxjpNhktoe/mPpeRlG0DfU2hLiSVuyac9z4I98HrfKmUA1b2AKq9X
 3FBw==
X-Gm-Message-State: AB4q+uEM20MMg26CZjkSXC/RRjewLmbTipuk9N3TkMjWFtqMlVmX9Bru
 zJldub6s5B5LSP13qj/97nMsgte1kaqz1lzj6VG2OslzH05ycWk30Pag1dL6JPuQ7VxsKxl0WBy
 OyuXZbVVrfKtUiH20KYkhz6HiS+dldCkDiQDIBe+lbRk0KLmbzxreOTsjMduqO740Og==
X-Gm-Gg: AZFdTZfHEaf+frzyZsbPmp1SMYCtaNYDCGUpmWiCVqUyOXc41FQgXOh+sqO1M0ei2wi
 H1rUjNJQ65FN7skb/eN4viBdWffMC1+kqJayFUVrQKR5nr/bzgUsgL7s0IwexbZMZTzdswTgVkF
 EU0BTJYhNcGtlf1NTXoscW9gEaYknZIqq/Y87NSdmYTPjOEeF0x+sdYI/nhhdWg9OJ9wCGNaIqY
 kQPH0R4jsyPvXojNspW3EtFvMwhiKjEhNSN74x0xBWIA/lfxUutDTAOMLR/43ep+KKTq69nsp3m
 gStrss9pm4cklno+hx0UHabqEcua+xbzsapczBnYV4IL5C7zZGdwbe2UP/r9sgVJuOFfVgg6M3W
 ggIgWKTVG3v5YoMeQxYTnO58BSehQIdwgVJ/0vqvw8Qk4w9bL5K/lMXYbNoL4n7CwTzHMX1C3ap
 lgtNmuT4WuxYD4mFyE/chSyzjZ
X-Received: by 2002:a05:6102:2920:b0:7dd:83e8:3159 with SMTP id
 ada2fe7eead31-7dd83e83479mr329347137.24.1797602937902; 
 Fri, 18 Dec 2026 06:08:57 -0800 (PST)
X-Received: by 2002:a05:6102:2920:b0:7dd:83e8:3159 with SMTP id
 ada2fe7eead31-7dd83e83479mr329267137.24.1797602937238; 
 Fri, 18 Dec 2026 06:08:57 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c7cesm19944873f8f.24.2026.12.18.06.08.54
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 06:08:55 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, Peter Xu <peterx@redhat.com>
Subject: [PATCH 3/4] system/dma: Document dma_barrier() and the _relaxed
 helpers
Date: Fri, 18 Dec 2026 15:08:31 +0100
Message-ID: <20261218140832.4251-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218140832.4251-1-philmd@oss.qualcomm.com>
References: <20261218140832.4251-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b253e7b cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Y6nM5v6DpIJWKSOtvIkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXzIVqWiWUiraq
 kTsmK4Ca1ZCTpsN8I1xD54ZC0jFy1G+annz4A5A3GbzJyzGvqdll3IxO8qvHh5kHOwYOVFwLP6U
 v7hEenJuXjhVZlPO9TeHOLqdYjZSQe8f+UDOihK+Cr0e65xZHSyaqD7LhWDXRn33V7se40QCekO
 O5Kki3zbiuAby2DdxJKjvDo2tEaIvmYdMt27BWT8JjYB7UxLtcwEvh11uFZacIgcayJtuc2pR7O
 o1MnIPaBI9l0U7zhEQItAE36g2JqAxMhBz/iXYan0KmvgVQcOVFSBMjW8XMkBC4G6PI9Qi43VyG
 nOIBbO/fs5L0RQekEhrEkddiz/74Sss90mqhJ6NjO8GVsGDPDwrN5/lBt3rAZ3evvJDLV1vkUE3
 X7EsF+AhxR0Vo2GAhQy4s/xZy6P+HmKDt06oxD4hL2wKMhfHmTtsjcUQUo/XIj5jGoVgHaH0/X0
 wxwvZsfonN+YP0zj2LA==
X-Proofpoint-ORIG-GUID: 7T5hji9j1vTE-Dw1hmgEu9LdqwYDyR6N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX3Bq4OZTInYd2
 19xjG+Z3NrSv/fcJrzzuk2dML0Y0uYH0PT1r9HPv0llIJUujea1FaqEHtz7tOanO1EM+AhfmXO5
 AZgwQGCFuSus/Dyc8clqQAycxiGBcWc=
X-Proofpoint-GUID: 7T5hji9j1vTE-Dw1hmgEu9LdqwYDyR6N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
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

Add kernel-doc for dma_barrier() and the dma_memory_*_relaxed()
helpers, saying that the latter skip the barrier.
Note that dma_memory_set() calls dma_barrier().

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/system/dma.h | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/include/system/dma.h b/include/system/dma.h
index 0bc7f34ed09b..cba093f80927 100644
--- a/include/system/dma.h
+++ b/include/system/dma.h
@@ -43,6 +43,14 @@ struct QEMUSGList {
     AddressSpace *as;
 };
 
+/**
+ * dma_barrier: Order DMA accesses against concurrently running vCPUs.
+ *
+ * Called by dma_memory_rw() before each access; the _relaxed variants skip it.
+ *
+ * @as: #AddressSpace being accessed
+ * @dir: indicates the transfer direction
+ */
 static inline void dma_barrier(AddressSpace *as, DMADirection dir)
 {
     /*
@@ -87,6 +95,18 @@ static inline bool dma_memory_valid(AddressSpace *as,
                                       attrs);
 }
 
+/**
+ * dma_memory_rw_relaxed: Like dma_memory_rw(), without dma_barrier().
+ *
+ * The caller is responsible for ordering against concurrently running vCPUs.
+ *
+ * @as: #AddressSpace to be accessed
+ * @addr: address within that address space
+ * @buf: buffer with the data transferred
+ * @len: the number of bytes to read or write
+ * @dir: indicates the transfer direction
+ * @attrs: memory transaction attributes
+ */
 static inline MemTxResult dma_memory_rw_relaxed(AddressSpace *as,
                                                 dma_addr_t addr,
                                                 void *buf, dma_addr_t len,
@@ -97,6 +117,14 @@ static inline MemTxResult dma_memory_rw_relaxed(AddressSpace *as,
                             buf, len, dir == DMA_DIRECTION_FROM_DEVICE);
 }
 
+/**
+ * dma_memory_read_relaxed: Read from an address space, without dma_barrier().
+ *
+ * @as: #AddressSpace to be accessed
+ * @addr: address within that address space
+ * @buf: buffer with the data transferred
+ * @len: length of the data transferred
+ */
 static inline MemTxResult dma_memory_read_relaxed(AddressSpace *as,
                                                   dma_addr_t addr,
                                                   void *buf, dma_addr_t len)
@@ -106,6 +134,14 @@ static inline MemTxResult dma_memory_read_relaxed(AddressSpace *as,
                                  MEMTXATTRS_UNSPECIFIED);
 }
 
+/**
+ * dma_memory_write_relaxed: Write to an address space, without dma_barrier().
+ *
+ * @as: #AddressSpace to be accessed
+ * @addr: address within that address space
+ * @buf: buffer with the data transferred
+ * @len: the number of bytes to write
+ */
 static inline MemTxResult dma_memory_write_relaxed(AddressSpace *as,
                                                    dma_addr_t addr,
                                                    const void *buf,
@@ -188,6 +224,8 @@ static inline MemTxResult dma_memory_write(AddressSpace *as, dma_addr_t addr,
  * or failed (eg unassigned memory, device rejected the transaction,
  * IOMMU fault).
  *
+ * Calls dma_barrier() before the access, like dma_memory_rw().
+ *
  * @as: #AddressSpace to be accessed
  * @addr: address within that address space
  * @c: constant byte to fill the memory
-- 
2.55.0


