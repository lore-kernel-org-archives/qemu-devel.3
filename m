Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C044606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fp9BPCO3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h/SuoYYf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaWRV-0001x2-Jb; Mon, 07 Dec 2026 05:59:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWQz-0001om-UH
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:59:14 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWQy-0004uG-6K
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:59:05 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APrpZ069573
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 10:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 u1QvepBIbFcxLvIasoVUvbc3rAQfI+ejZ3CUFhlBdD8=; b=Fp9BPCO3FCv/cv7k
 148uGDiYbltV8khq/8KOpQ6M4hiEnFFaBdETOPd435toLZCZ1pwuHIj+byqz1sQ9
 1uQ90v/6F3gu8fFrbt1M3KHqQ+2iMnmV0O+IjrOaDGX6JxNC31CZNJMARt8AWsJq
 5sACfFvDlTasnHt91HRGFfHMxV07kThiyKF+uNg+Whzr631LNPVuD3PbsJw9qRrO
 rsM8+YYhO0BrxJNo00SV8dbPL+45JSglnCCpP2EBbk2yo8Jq9ht5iJXsSn86zsoI
 BaMPBpOUlaDkHOXkXYNfTMhJmls+sJu/WIYPRwY9qWly0OOPPrSXlQS4raT5H/S8
 c4HvQA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8getg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 10:59:02 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so600485885a.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 02:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641142; x=1797245942; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=u1QvepBIbFcxLvIasoVUvbc3rAQfI+ejZ3CUFhlBdD8=;
 b=h/SuoYYftmUY02fbNw6txgypPH1B5aius9JvkUwiYVFvx2fsAndt9TCFQ1NTbzgOsb
 qSrXm9Qkf+GjTCz/T3iD13tw/3AksNN57drNbbuxm4rw8JIn2XGZiLJqav8U2QZPUAv8
 juqZLy6WtcHh1lvpTgbZ4taq3dNK9tvDdbJhwlBplN/pshdZf5Mzzp6zKQsu1pJmIjXJ
 F9YQB2gnp5TBjRJetyXgrbsiv/XxLoU37rVpKZtPGGIM0EkTBknCl/yP5xd8ecmP3fTH
 8mWRqSnsCh222m9tmK7Zodxq5vgRR5gBqHsYYtlHIGkdNDwKc3ztNTJJ3Q7oRuwU5758
 aU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641142; x=1797245942;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=u1QvepBIbFcxLvIasoVUvbc3rAQfI+ejZ3CUFhlBdD8=;
 b=Uhq7KlJpwA/oFMqpG4gxAuQPn7jfWf9xD457sOVnJChhyUKHcHCCU8N3GjeZl/biAh
 HlJTX6iQVlyX6FmNFcLIO7wiky3qqaFLph5AWFHw7ZGk8pFHVkCJEMNlsWrG4ORyWCNg
 jlb3JB9q1iTKOObJc3JitbigQD/SicJ1GUTlxRbN9/SYZ3LcWwj0VSHtd33iGtvkcCEx
 EwgYsHY2eANvikbfmggJSeCwNrN2+2Mkf02A/vzzMb1k5IHWn/QUzsQUAMYsCANDDNih
 lh7YsrxN7M+UBUDRcLv7XvT51yuHrnZ5aHoqPDNNkoQ1vcnjkys9VSfHCfAuq+VzYyRT
 QGqA==
X-Gm-Message-State: APuU4Z+dKXVJXX56eh4Qjbft0jUcSnmwUnYxUvyeE0Dw5qugCpwV/60w
 Af0NjN8n6bRwZj5Hxe1B/TJkY7CK17hSUqwDxls3nKg3TLkuwcNRIJzMaI0NbznPTs+bVPcfV7r
 Rl7WOe6kHp5ZpC1+wnt9EtQ1m1ICJ95qLDHcjJe2vEt0gzYWpOMR6AK/J09mBMLJqDQ==
X-Gm-Gg: AZFdTZe90RsELodiEb/gDxjOZodbHweV/A+JpQ1Xgg5tBgaNDJ5XzEJYfNQFlEW3F0A
 Rr+6mdJsv+3Kgrnud33N/PiDq7n9xFmA+BMQSZxTvUVvr1HS1jszrm+1kfH8XyUtBDmV12t422d
 h6MAWe1z9rfyiqOdeHhqzW1bBm5LGK9/h8b6JKDSVZhr3oqupAAvyPH6+OKJ6jKV/xAJcvDq1bP
 J7JRTgbZdWs08rMPJXsoQyZR4P7X1hIYJvB8vxrkm12I+dRPEMXwA9N1Wua0kg1JDycz0oGeq8q
 O99pU92H+LLQO+BGJ5e/Mbu2o8qeABiTxypUF2z8/4/5NTjWsfkY8COBnZXbZxD/hpNWtvpD+gY
 7anXsZ8iACLWKS6FD+z6ndgXHlGn4vXJvGv7eIEY7jxp4yseolA3j62ZnRGBCPG5ztRj4Q+1klR
 9/qwLdgtq7ABvogw==
X-Received: by 2002:a05:620a:6891:b0:949:70ec:7e76 with SMTP id
 af79cd13be357-94a8269098emr1422038585a.1.1796641141803; 
 Mon, 07 Dec 2026 02:59:01 -0800 (PST)
X-Received: by 2002:a05:620a:6891:b0:949:70ec:7e76 with SMTP id
 af79cd13be357-94a8269098emr1422037285a.1.1796641141283; 
 Mon, 07 Dec 2026 02:59:01 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf168fc52sm84841625e9.0.2026.12.07.02.59.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 02:59:00 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>
Subject: [PATCH 3/6] linux-user/aarch64: Use CLAMP() in gcs_new_stack()
Date: Mon,  7 Dec 2026 11:58:33 +0100
Message-ID: <20261207105836.99185-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXw9aZTMfY/dxT
 L5FrpfLzfOldXx5ZQhlqA8q9Aizo7zLlA4DT6zhsMd24q72W5CUcYMJNxyt1zF8LDQSXK2G3X4z
 Y7RqpR2Md9Gthk6RUYwpQ94Ust7GM6I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX2empXmIJBn3B
 A1Q9I0IQBuaXZVeHaB5cXONqIEui7tMXJpRnK1eykXTYqDMD1AyLKKP1xDSB1THondQ//S8Xiee
 mDCKp68SLKsCRsvkswYYAyLfUzVgrU7B8780gjvatOu9UPpVO+VgWYwg6LaI4ltnenGiTxW4+Kb
 sPD/DLdHDTuprI5LeA9KLKnM0fbQRW78uNa9/N8YHluj5CXEIKEzp+9yUaDuBPZHP1yHUFX86Qh
 IqsbbQ27jmBpZEzPxicRv/hkad1fekbATYCEgUq6nW5Oef+uBrENbcLfSS73LVGTbfqbhcSgSAQ
 wK0fdGL55blnZXH6d59/r00eSjOKUC/KCWKWhfTNk9JvMKZ5WDDDUAbK1GXVDguxd5/gMj2pTsT
 2GH3aQCQY8myTVrfEJU1l8yA/9ukiVXdn5APUBajgaUnjYav6DIWyZpU3M2jVZHZV6m7Ga2R2/E
 8qQeG7dEWKOBQmpMdLw==
X-Proofpoint-GUID: 0V3Il6uoj8nEvTLne9EnvXsVGWcTBUMJ
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b169176 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=m5Ej2295qxomJeXjUYkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 0V3Il6uoj8nEvTLne9EnvXsVGWcTBUMJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following macro calls are exactly equivalent to GLib CLAMP()
macro when low <= high, and for no other bounds:

  - MIN(MAX(x, low), high)
  - MAX(MIN(x, high), low)

Here this is the case because TARGET_PAGE_SIZE <= 2 GiB. Prefer
CLAMP for clarity. Convert using the following coccinelle spatch
script:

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
 linux-user/aarch64/target_prctl.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/linux-user/aarch64/target_prctl.h b/linux-user/aarch64/target_prctl.h
index d91e75d60d31..448acb5e8d88 100644
--- a/linux-user/aarch64/target_prctl.h
+++ b/linux-user/aarch64/target_prctl.h
@@ -240,7 +240,7 @@ static abi_long gcs_alloc(abi_ulong hint, abi_ulong size)
 static abi_ulong gcs_new_stack(TaskState *ts)
 {
     /* Use guest_stack_size as a proxy for RLIMIT_STACK. */
-    abi_ulong size = MIN(MAX(guest_stack_size / 2, TARGET_PAGE_SIZE), 2 * GiB);
+    abi_ulong size = CLAMP(guest_stack_size / 2, TARGET_PAGE_SIZE, 2 * GiB);
     abi_ulong base = gcs_alloc(0, size);
 
     if (base == -1) {
-- 
2.55.0


