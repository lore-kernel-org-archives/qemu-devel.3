Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3BB606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IaRw4tgM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XqjjfJ+S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaY24-0001bW-Vx; Mon, 07 Dec 2026 07:41:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY1m-0001Y7-H5
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:10 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY1k-0006zO-Ob
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:10 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APrVA069415
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 12:41:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 v85fbufpaLAhXeLH13ewKZOEa2+55H10t12paEWyPhg=; b=IaRw4tgM4quAQ2h3
 UTr/yuCzsNR3kS/YB94euQZNUe7pG+4UC2teddPR51bnyReWy26N84SDiwQuESRC
 fhDMchNOk7oqHGKvzCxesjutgNLmjKysJLfu/2FDmnfy8BPj+VjACQUre9e2Ev1w
 V/NcTamUHLjxf0syKdBk0JLNhb8vBrZBzOYup3wGZbyogeroElaL6RhclgsmLgxD
 lDsqw2dRYhGoR6C56oep0op3K/9woc4UhGMqia5rIab4Hc7oYAme9j1sHAHKnQTv
 9FHnfUexbNq1K9kJEp/asNjIDc7eLIM/B1bsCZxF6mvHR3DodG1g+rUNEbYTDJZz
 M/lA3w==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gu6b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 12:41:07 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7d8f1605f88so494222137.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 04:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647266; x=1797252066; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=v85fbufpaLAhXeLH13ewKZOEa2+55H10t12paEWyPhg=;
 b=XqjjfJ+S1jejoArAGi/eHy6Q397QpUZ2J9CJm9/AaabtWLefJg0xm4oH3vtiEv2LRe
 yAD9408Ie9IEWcOmC5PmFhFrz9Vp2H/8bEFtDLKGikl/NTcx+o+7Lk0uEKNAr075aj2K
 YDGya2dgqPI3hrdULnuXHXg9/XnLabgeRf92sRxxRF4bCXHrOrbo0sFWH/l+P7Yk+NBh
 65cWfaC4Hv8pSrLWF4vsWW+8CVVbEY4ke0KJcqzk/nFHP4uTRc3rLO9TCNIe5wrXe2nw
 aya9R0+zdv5AvsOIvReWvZ/3HPRuji9c00LA7rP63krCfpvYhTgDIfpLg3Du8/evtzA/
 3ySg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647266; x=1797252066;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v85fbufpaLAhXeLH13ewKZOEa2+55H10t12paEWyPhg=;
 b=ILwwVyN4jWbtvuOOd3d8ut3rVn2RoLwJ7r4s/BSYdajPU5eSfdJbPMi1qg/zPwPn04
 hdpbh757XH3OMEWq3RsLP1rl0wzJvfmJzb7EhmGPwxg2u8lnDZtN4FjFgyXhyBxOlfvT
 hAD1AAKcUjPV22vriVRzUEBkgxJmbYhYlUue2CSznglgbL9aY97v4JBPb7AEmZuOwLa/
 luK5zptsxGunE8OFNmVWCil7096y5XQ202CJ+f/WPRN4P3fSoZ37seEjtsafz/huOOZs
 X/fSKI0t5LAtFpqClQwhS1ZbklZpVYfkNvEgV41Dt8ckAViE6qe3eaS7AVHXWb0fhA2Z
 /20w==
X-Gm-Message-State: AB4q+uEK6Q30SOKdW1vsBtWnOe9KUssiBVFAuK3+Z2WtzOGBwO2E4ILI
 k1DejIa0+9qMmbBR04C+I834s5ZJgTeg3SPvbCMO1ulnOv7dGQ71aGGxHFzGmGxOEVZOlmezTup
 gmXTYKmFNMbz1lExf0esZHzEIBTQ5heoKx9FGzQWjZn/dhPawoOwlsoTdMvoTNU8cBQ==
X-Gm-Gg: AZFdTZehEd3VyjZ53B4InhTHucXkzfpindwQyK2DBMSwca4/KACXkQiGa53SIzv1eMP
 nkxxH+JaDBgpisn7ilpewCD9fzm9OLaIMPjQtfwm516P6O2Iu9W18JqdA50dCStRnNdxQ+mmQYQ
 01FyUEtKuNXet62jl63G24dlYyilkMYYRuy3Qs52cpBfP1v+W0zCgiRFlaNUkulBk2SzR/CbayL
 +m9pNkquUZcYWR8L1wN9F7fin/lGqvri9t+ag6dFiTzwy+9WEVWv7l5+2r4dW3u1ZIqHRo3kDab
 s5RF1Y4bgepKm+dzF6uXrZxZwQ5OVu5hAuQrsk8vnGI9ZAiZB1uhcBI8LW6+Mt8UJjUn8/+L0Cw
 jAgUmr7a2PHvBfVdZdtT7oSpUWQ1BZ1hl0tpB5yVKhKoip+BBSyyGA4MdTD5Ds8xOjo+SKD80+K
 DvXRj7KLq6xv6WSg==
X-Received: by 2002:a05:6102:3749:b0:7db:19e5:ca04 with SMTP id
 ada2fe7eead31-7db19e5d228mr2653472137.1.1796647266285; 
 Mon, 07 Dec 2026 04:41:06 -0800 (PST)
X-Received: by 2002:a05:6102:3749:b0:7db:19e5:ca04 with SMTP id
 ada2fe7eead31-7db19e5d228mr2653446137.1.1796647265782; 
 Mon, 07 Dec 2026 04:41:05 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm23784473f8f.34.2026.12.07.04.41.04
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 04:41:05 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 3/7] accel/tcg: Rename tb_hash_func() cf_mask parameter to
 cflags
Date: Mon,  7 Dec 2026 13:40:37 +0100
Message-ID: <20261207124042.12364-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207124042.12364-1-philmd@oss.qualcomm.com>
References: <20261207124042.12364-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX3wAOa3NupPKd
 X9Y0uu8Q6S38aS5sJ9PPPfHw2x9YqK/2SQd4gar7FhomASruD05QitrWrJ6l7NV5xIyUhBigncv
 K4ba0guk4zQCm3gH9KWSGuXIOHP+9So=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX7eEM4CeQLrGo
 G3PViljWh5W8JeYhtUrWnpOUT9MFbatxQXp2ZgEK+3GQeK2Gir+DeWlS2aDof/V7bzBGyT3NLYc
 L3A34CaO8cqE6jW+WzNTBXleJv135By+odpqWw//8zgFVwMv+u4PPnEsxGn2xdff7zc3fNNdhCQ
 ey3Gn5rtyRGeeDkJSB3E7SuVeiAk+qkYtgy+0WYJy220iT68pY2MbDGZB2LEtMZYokQlCJJBe1o
 MCpwA5H/CMXk1XYuZvmw0ZNrg7jyX4jlwr59ZqXjgSfur+GP4JM2JloIo1L2+UDqAW+j/AmNYEn
 z2PGIWQMxyvBLi8FJedpY1dIrV/c9qIzDhdIP3IPlbx6fjLGUGW7BTMC6r2B8KwplOgtyz+ckZs
 gQt5joZDduzUFI8rPnOLMVa5H/rwkVPDr8vfmaTWu6/09UkVSwFqVfkWzw5RtQMbyTXxA9iDH8a
 zpo4LjHgrXSuU7XDl+g==
X-Proofpoint-GUID: EE4KYK-0hTFKAv0587ttecZ8NL4tcjt2
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16a963 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=JwGwFo6gDhCy2BxELkUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: EE4KYK-0hTFKAv0587ttecZ8NL4tcjt2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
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

Since bf253ac606de ("accel/tcg: drop the use of CF_HASH_MASK and
rename params") callers pass the full cflags, not a mask.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 accel/tcg/tb-hash.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
index 819b594618aa..61bd5ef90bfe 100644
--- a/accel/tcg/tb-hash.h
+++ b/accel/tcg/tb-hash.h
@@ -63,10 +63,10 @@ static inline unsigned int tb_jmp_cache_hash_func(vaddr pc)
 
 static inline
 uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
-                      uint64_t flags, uint64_t flags2, uint32_t cf_mask)
+                      uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
-    /* Fold the upper flag bits into the cf_mask slot. */
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cf_mask ^ (flags >> 32));
+    /* Fold the upper flag bits into the cflags slot. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
 }
 
 #endif
-- 
2.55.0


