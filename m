Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDB3606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EM4VklUn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3FWHggx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaWRU-0001vi-FQ; Mon, 07 Dec 2026 05:59:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWRE-0001q4-Ue
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:59:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWRD-0006Br-89
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:59:20 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APqJL1527233
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 10:59:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QL/XaCywRO49E6Tm66T6G3YxPTw/9TKe5qMQF0f25vk=; b=EM4VklUnnaN8ikFA
 ZUCwHRCiE7CG7dDKRuGrL+8k3IoxegzuDOxX1L4vYHBj6qOg6j1n1fT22TwjV4Vk
 DG9PgR/2tQ0947+0AYsldco52nv9doBWmLjxpZlch9KFOkSPl9mqx8N6Z3xxEYqX
 jdUQK4eAC1jpsF3TsqjgzIh4P9i8LlK6gXNimmrsT1jYsdVj+NSFBGS4Y0R3OL7Q
 4AUVTK5vzuCkCe59Y6oPLycM3SQJzFxRjg6WRqtZk/OdEnisqkKGc6VOQHIV7bn9
 9X9t2s32paoBcB/xURRlE7g0zY4GbdGcCuSl4aVKO+ppVKuhLPF0pm/jWzMSakf8
 v8fcdA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg68p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 10:59:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a7d3639e1so517385385a.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 02:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641157; x=1797245957; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QL/XaCywRO49E6Tm66T6G3YxPTw/9TKe5qMQF0f25vk=;
 b=N3FWHggx9xUUp2ULvbzNUaBkVcRhWe0gouLUOGBB/ZrYg8w5tVTZwAfXCX0m9FhBIF
 Sn2EzsilB2inomyJZcpBTl+kedHrWbyqZBluy9KEn+ZcNoaq8ab8/NJmR9TiRzeXMkH2
 rICuCqstaasDSDPKlss7NSbfhevpgSuwieH+xRSbOHmCJaxwNqeyGB+iAR3GiTw46EVg
 wWNDO9qOxaD/ATFr7CFlMwanSRjSEb9byC9I99XF/CYdTGWzCnYfOFDn8x41xSmQhLVR
 tMn+kfwq8YFyudBKdQcg3Mkz0YODXNkwnoJlmX9bXUJhjN480/0DOP4J2ErgmsAM1BFk
 RvfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641157; x=1797245957;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QL/XaCywRO49E6Tm66T6G3YxPTw/9TKe5qMQF0f25vk=;
 b=Zh5ZqsqeFvNVuKU1P2rC3323pmfPg2SsTuVB5BPzcfho2Tm01p/GwEIpyStwfpzmzI
 B78PF0lrY/69vLekzjaJQebcnZY2gUrTcMrgXvWH4AvacN9gKiIklH+SCofOrxQMcCkh
 op5hG8L5vBfdizCFYNl+GHXzURMBSP8hIRa8U3CWpdig+1RN25aE4BFLythT64spantb
 bLUJprHVbvrbG1zZjg2eu1G3xbYDbfUZRHvyLEMwOI8q195FHK7ZdDAspNPZYuOwBPI3
 mZPizhy2yrDFVWtV+JTQX/lSnnSkUO+8s+VZ3jBYVPlS/SMDXr+uHNFmsm0SRpY6Eabq
 he0Q==
X-Gm-Message-State: APuU4Z+X+zuTUQCrpz38F9e+OBRwNVdzLCkLbCutoVSOhmdMnvUCnbLQ
 5qgcl1rvPXhMniWVMbDyHlLaZyTrybTNhpunL2tB9L9DduHlx/xkkLeNz15pZGOwV3ZYf2tu7nH
 fJTv5ZlZ0hGXFphU6E69t7/5j3/KfWFbBDMqZ3yYkVH/jQSlrNymy6baIjzyQY/MAbQ==
X-Gm-Gg: AZFdTZfdGoSZJL7UZ7tJTL1IvwQJgrwLwFcQtjwvJf+6SlaIM3BU2nzAzU5DOUTB8sE
 DgtrE87pEafiBKCkL3bMMNGup8rk66xyCcU33MZcL416JNRTlfeNy5kBovOixdLgIC5wFFnK+HE
 4Mzmj9+xUBhNZnQ5xtVPue+nlQKUVuHnzTlC3XO9LLkx/gCq9E8UOYMICRd26EW3NYySswH/5IA
 CfAy8bpdlPOlQeYkXG36U4ZAMobvHeqMbfRslxw/o02wMy+HrQOVmvWJhEtOa1Y+ccOQeTkFhl3
 Xr6H+cdNx9VZS39oKbR0pRybxckJYwukT9Vv9jLsFTVaIxkO0yxOgdIyEiVGM9SuSiZbpSMHfvH
 VxjvAyiodL80FahtAu0vV8we3yk/hqljGeIHfAaKX1tFEffKLzSeiV1vxHHeUDkjOu1HhTtWRrE
 J2adV4qAskJkrdWg==
X-Received: by 2002:a05:620a:4407:b0:949:7792:1106 with SMTP id
 af79cd13be357-94a8268d7e0mr1404924185a.1.1796641156750; 
 Mon, 07 Dec 2026 02:59:16 -0800 (PST)
X-Received: by 2002:a05:620a:4407:b0:949:7792:1106 with SMTP id
 af79cd13be357-94a8268d7e0mr1404922385a.1.1796641156192; 
 Mon, 07 Dec 2026 02:59:16 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2d6aa8sm232579445e9.15.2026.12.07.02.59.15
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 02:59:15 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PATCH 5/6] hw/pci-host/astro: Use CLAMP() for map route
Date: Mon,  7 Dec 2026 11:58:35 +0100
Message-ID: <20261207105836.99185-6-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX6Xy95QUoKO+n
 wPnhNnO3YoFnFcKD8drHd/zv9F863B3uqdf5uyJaZpUwef+F5R6BE7GUHcUnxNr74+YMiqWg8t2
 ++oiOlQoC5BDN6TVq6OgJ9GqEwa2teM=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b169185 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=3ybhIIogXaRh9sd1vHAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: idV2BeggMGkplbBACDGQxAvU6GbfyoXx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXyBekjxzDoiz3
 lq0myVQKWCrK8jxpf7lcyPNa83DooKtIUovy3HolGiGPH5EjYrj2JxZoaEW2csW1U50VRdmt7Gv
 BpsJdbj5Qs3LlhI7QV2vWly7wxipsWvK4saC145pDlfNfgyRHkQCATTIZ/ltppsT5fiEqBpzFmP
 pN9KGOFiPF8ECXL7nhLNUZeWzMGi5NG32mkYqE1xfWH1epRI65a1UJT6PS27GBojJELNyTPvh9k
 39YEFs9m5wZWxeRPkoVxBJWN4PsHF+ignl9g7qP+4JXyvlr2pQ0cun4OETIEFqZoi4lAwq4cAWy
 5v9zPoAXk++mm96T+BmMUxOov+65iCUxPeWwGGgF332ZACuireEgvbL82ed61MrsOzRODrR7IxH
 cB/5+t3AlRlfTfuf0OvyxKr7t1kT93/g9FoKeaLaVeZcWkOSoxbTGHJxROm/pR/qcP7NXgNHW2W
 iUFUKL3sZdrdc3wGjMw==
X-Proofpoint-GUID: idV2BeggMGkplbBACDGQxAvU6GbfyoXx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070033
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

The following macro calls are exactly equivalent to GLib CLAMP()
macro when low <= high, and for no other bounds:

  - MIN(MAX(x, low), high)
  - MAX(MIN(x, high), low)

Here this is the case because the constant bounds are ordered.
Prefer CLAMP for clarity. Convert using the following coccinelle
spatch script:

    @@
    expression v, low, high;
    @@
    (
    - MIN(MAX(v, low), high)
    + CLAMP(v, low, high)
    |
    - MAX(MIN(v, high), low)
    + CLAMP(v, low, high)
    )

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/pci-host/astro.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/pci-host/astro.c b/hw/pci-host/astro.c
index c688418dedab..8bd0b0dd184d 100644
--- a/hw/pci-host/astro.c
+++ b/hw/pci-host/astro.c
@@ -564,7 +564,7 @@ static void adjust_LMMIO_mapping(AstroState *s)
 
     /* read LMMIO distributed route and calculate size */
     map_route = s->ioc_ranges[(0x370 - 0x300) / 8] >> 58;
-    map_route = MIN(MAX(map_route, 20), 23);
+    map_route = CLAMP(map_route, 20, 23);
 
     /* calculate size of each mapping, sum of all is 8-64 MB */
     map_size  = 1ULL << map_route;
@@ -697,7 +697,7 @@ static void adjust_GMMIO_mapping(AstroState *s)
     s->ioc_ranges[(0x378 - 0x300) / 8] = map_addr | map_enabled;
 
     map_route = s->ioc_ranges[(0x388 - 0x300) / 8] >> 58; /* GMMIO_DIST_ROUTE */
-    map_route = MIN(MAX(map_route, 29), 33); /* between 4-16 GB total */
+    map_route = CLAMP(map_route, 29, 33); /* between 4-16 GB total */
     map_size  = 1ULL << map_route;      /* size of each mapping */
     align_mask = ~(map_size - 1);
 
-- 
2.55.0


