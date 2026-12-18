Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04E0606A681
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S4kXjRkA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ifwe3E9f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYeS-00043E-Cc; Fri, 18 Dec 2026 09:09:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeYdx-0003Uj-2V
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:09:14 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeYdv-00081i-EU
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:09:08 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfsA52075069
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:09:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AsZ9MTIfRcA8I/j+eOoM6J7mjtTknFvDqJ0P2NaNOQQ=; b=S4kXjRkAdbykrs54
 EnBvuMhaeBDzygvEa0aa9yR1iay9178bprHRSRYYefbBh4D/MknnEmNvPqdho1WR
 FGG7C3c0ahGtTq7ETFgnTVxczvftRwd2uLCXcFLo/2NO85q+T5T9ur6iQKqZEhQQ
 4Ft2p4OoNmONTXQUq7O/F5JqLZ/RLkjAbLQdhCM8J/AlrjjSeg62h9DF0Ki9IzjV
 tikAl/dPnEGg2F7KnW93OpgvPCiDCjkYqQ/h05OKHM1Ppg9Ufwcs40+dTrJo/rru
 Aa+1JnD60u4RpXTx5wX1isDPKWqNAS43GP5sD5XhD2j09x29RZYj8qCIhapyfuJ/
 dVoSFQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5apdq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:09:06 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7dd87d8a5bbso28591137.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 06:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797602945; x=1798207745; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AsZ9MTIfRcA8I/j+eOoM6J7mjtTknFvDqJ0P2NaNOQQ=;
 b=Ifwe3E9fxD3CzCYy4ERI2b3lAVro+AIRICbEFNmHePuLPdd0j1AOr11Jh9+UUrj6bS
 yP3c8LHap9L6wxxl1JvqR0WfkEeVXEIlQqYI8HMmLCWzLHYhY2+bnH4DoDLWgxvehh6l
 5/tRBsCH7Cg+yIQNZZTQIrWwwx2d3S1BoNPmGb+hFEHDNkNRlDaaqHF9tUhJ2foBYHJK
 XZ1lUSIvOkLjzKpEidy/YkaBoTs11JARZnOrbZolNU3mwUtzWeoS7AlooCMW374xUZB+
 8jxQPiSIJYnA1wSkJBAWY1N4oOpaD3LdQrvBZAZF3MpVnbwboTKI53yhxjfYc+8Yl9uk
 pMHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602945; x=1798207745;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AsZ9MTIfRcA8I/j+eOoM6J7mjtTknFvDqJ0P2NaNOQQ=;
 b=HF3ccKFK8F30cM7pht/l9J4inO7VD7dGM9YU2OtlXvuwSJKt2/uXs0TI/76w6dbAwD
 zdnSVuvvFLzebPgKivaAYJcO2TK8EOQwHt3iI6i/cwa1zxK8c2dVRo1ctdpQadLmbSYv
 ucd9uS6CnnwF4V3ApSN5uI2b7siY5MVkSQk73h6hxP2+pQjPJ8obMEf06umlCll05d3e
 x8NsFv4eXGGUe0NV1ZPNvU2cK3t0QSRT5Verl6gAg6buDk6kLVDcA0qmmWq36UcbNo4/
 TQ6xPZ7taiWRIU2GMSVJZc132+LOAj639kpSJgvVZfPsGGU4Tu4QG9G9CbD0hK4SU772
 znjA==
X-Gm-Message-State: AB4q+uGgfFWbBijFkmqUwNom4tNuE4cHnuoGptu0qVVBRyQmG592fU+J
 8fqJ5bXa5BFBGoFRmqmn26Rjrs9/+TGeaItkF5oMPi2lnhvEH2UN3tCQHneL9F2JqX3qu/TzhmK
 3PdyB6679icf2yC8QUEH7uLdkEYbeZKgdg7Y1353fxy4BdclMIBjBEGQzFlm2kRed3Q==
X-Gm-Gg: AZFdTZfdkbiODPgMQuDiui1U8MXYP2yvyXt8afbTbUaFq61OBCNfcWb17jM2BfanV8W
 Vt80IfmR7Exp3vo9WLWOIlALDHMqWTuaRInK2CWZgQhoV6u2dzlThpP5fh6Lsh0QGe6AkwkT+bI
 foLFOiFYyCzKijMTmfobNhJJj6Ddu47uYYmbCJar3LeEgdn7YYOqfwGw07uFhzAl5DGiNwbxmAA
 Z+mjR+VbLqjR5dg/Uey9ezZ3QOlIUGy3EdXCImvjbVbZe8avKHOuxV9a8r1n5DxUbwPnbLAPBlG
 r7bJ3gpSr+dHhkItu+b83xMQhkVZkVIqWg8LvH9abspmNqENHm6UAlSrY87Pq421H1/Mpdb73hu
 y0limT9t7BwG9/s1j0GdlM+JBuCHhv+L26warg2Te6It71//aTNELSLkl8zuHUbtqLmeM/JBzao
 l6Y7CLEkP0BszfT0mAP9BBIzmA
X-Received: by 2002:a67:e7c6:0:b0:7db:2cf2:cf09 with SMTP id
 ada2fe7eead31-7dd6c18b698mr2502472137.6.1797602945078; 
 Fri, 18 Dec 2026 06:09:05 -0800 (PST)
X-Received: by 2002:a67:e7c6:0:b0:7db:2cf2:cf09 with SMTP id
 ada2fe7eead31-7dd6c18b698mr2502384137.6.1797602944393; 
 Fri, 18 Dec 2026 06:09:04 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecc78fd833sm7779223f8f.28.2026.12.18.06.09.03
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 06:09:03 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, Peter Xu <peterx@redhat.com>
Subject: [PATCH 4/4] system/dma: Mention map client retry in dma_memory_map()
Date: Fri, 18 Dec 2026 15:08:32 +0100
Message-ID: <20261218140832.4251-5-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218140832.4251-1-philmd@oss.qualcomm.com>
References: <20261218140832.4251-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX0aDM1EnRMzj3
 T3rsF5uuO/RfGzlkFfYAo0JrXrzQborHEkybfR0oaeZt13AQs7yYzQf0ROlEnzhKeFWWM/26eFJ
 BtSlDWXMz34BjKTYWgct3z+RdGm1WgO6EXTnZWjB3UvT8OG0DyKncNxrAejMsvlGR8TU1yy9Je6
 IF597vxexpsULuFMKhm3xzhBX1imz0iH9E1/yHuhariUQQ28HJVtK9xweyIjQskJdpgSO8NtBIQ
 Th4iWkEqgR8T2IxNxl9vll8fF8F5mQG4GXjfJKu6T5LAkpRPYrEf1HGz/TKXWZrle8kgzNkY7RE
 eVDJVrr63Xci4q9SXBJ5nAKkHJKveAh1nQS9i7q+ZaYhuLinZbXTevSKleEVICEXbWO32YBBKFt
 vkDFAtax7utN10RPoP6F9TXH0T+8G7V286DRZLS89SkuqMnksWGr+hzSsQ25Abi7jif5W0GXetN
 jK+YTfZGyKJ/7oGa7Xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX46Icpe+tLmI3
 zitnAD9jJ5WPO8QGgNxh8vmbi9j4VtP15qZUR8fcKi6t1OLLP6TiJrkLnMIwZIPw9FzjaH6KJvL
 7XOSDvOHiBaMZc70k5QUjX1XaAt07J4=
X-Proofpoint-ORIG-GUID: 1dZly-hzIHD7-kMks1W-Q2cZTmmVbWRj
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b253e82 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pUjq7_7VIApcHPaq-NAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: 1dZly-hzIHD7-kMks1W-Q2cZTmmVbWRj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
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

Mention address_space_register_map_client() can tell when
retrying a failed mapping is likely to succeed, like with
address_space_map().

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/system/dma.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/system/dma.h b/include/system/dma.h
index cba093f80927..4e0b200ae664 100644
--- a/include/system/dma.h
+++ b/include/system/dma.h
@@ -242,6 +242,8 @@ MemTxResult dma_memory_set(AddressSpace *as, dma_addr_t addr,
  * May return %NULL and set *@plen to zero(0), if resources needed to perform
  * the mapping are exhausted.
  * Use only for reads OR writes - not for read-modify-write operations.
+ * Use address_space_register_map_client() to know when retrying the map
+ * operation is likely to succeed.
  *
  * @as: #AddressSpace to be accessed
  * @addr: address within that address space
-- 
2.55.0


