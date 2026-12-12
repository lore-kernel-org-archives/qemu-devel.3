Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25603606A31D
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=meM17cEp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bYYHBvKm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPMe-00066G-Fa; Sat, 12 Dec 2026 10:50:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMc-00065b-Rn
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMa-0005er-VZ
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:22 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58Wcl190578
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6GT9kd5ZyfBN1A2ynJ0olVfr1tgj+9x7l1fFsz9da5Q=; b=meM17cEpBoM0U/XA
 X3g66eJOtqzrSbmuzehQzqYdgTodtzeGf5LoxQGHyjQDRk8eE5+fVkvaj6sdvnsM
 KAHu4pq6s0u70DxklHFDPZLviedsSNHpr0EQV3Ok8r6MBz6yDgkZwApVzry+5WcL
 /0UT0fjEt56C4RzCzbzAdKOMQamgLKN5EXXi0Hw+O0i20/BMBtq4UQn1Q/JXzue6
 3JsioUwe4CRp5gYMcKEhzYoASeMEFwJB/IKte7DMm7nlSsyA/7k4xZGbWxIs+i5N
 Klg5qhZiXP+WRullUlLbZ47MtUHWC3m5hirAcPlkKTHDezTYrffi/4DE1uWjFWxi
 4VuA5w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrh0ct-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-389f9109379so1843316eec.0
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797090619; x=1797695419; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6GT9kd5ZyfBN1A2ynJ0olVfr1tgj+9x7l1fFsz9da5Q=;
 b=bYYHBvKmI3zLDt20k2othGojQRWxeLf4CFANnN8hzxRwFgd+dptXRVlX9Dxqm+5uRs
 4CVOK7mlCUughx2fGpYm5ae2raukA0xpy2Yzvsu7JYmA4oBXJJInNfGgnns6QXRYwDFV
 5Gj/wRwXEPLrm75Im91cdoGkCgNqROoYWGoKdz1pWYnu1pPI1uUkBCSsv5Y07Tf+AYpm
 BGJ68ScHoKWPsohkqLStZPNGaFKCzQhsd/enqzFDdLx5OCq1xfYVQGDqJChq1uWc7UxX
 7R/FNOERe6w80pBgUPixcWNTy383BzO5d+isJHXcNEJw2XeNSpH99/9We0Ozy+PN2tzq
 G7Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797090619; x=1797695419;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6GT9kd5ZyfBN1A2ynJ0olVfr1tgj+9x7l1fFsz9da5Q=;
 b=iMaNh8b3MLXvN0rYCwIsy5qhDV7M7lFrz/8ROQuIbcnE4ooY7PqpIBIg0iFgzXrm/A
 1Bj6UNKyGihhDTyvLyL1vVdsq6oCoQM9zrpktJHXUUQJ2j0lcng8Ed2nt9Qa341/gY4W
 3cyoe6y4R3v/nEXuMRdTQQs1ypPFnOna/02geziUfBSQuGGTZbOe8y5gsQP6X0b6BKU8
 piICO6o6VsDw9cwEKEn2KQCAZkghbyIARZhp+DcJ3CVH4DjR1aFxLbq2KngrMlxOLG/U
 FuA9zDVvhrFsFTMJ3UHaI5UYBFncvSgRTEjctoiI9FBkixzti5gYzsyVZyxJa0+fAmBg
 XfIw==
X-Gm-Message-State: AB4q+uH3wugeP+FQKA20L5Iu/ZekhsNUzyUvBOAd71grbNQahuw/87PD
 kflujEQsuppLOsMIRGukczTEVhFeGw5gIkhnpgz0AO88PZNjIiiH9GRPgXPBOVcDeml0QSI7AZ4
 pJU680o+YANTpgGRODZDNwredJwhPhfW0phL/VL796gYxKhPj5vUc2RzoolPpJvkMTg==
X-Gm-Gg: AZFdTZf4kTsFiHkEQOC7Ee3JBa6qeH85ZHOFYfqPYFnHqeAKY5ITyV/lMnWDc6eJgOP
 x2ciMRKnaY7xEzSELZbhH/nhacyD29tfp7ub9S1Vvl7XfwklQPoCCPwAmnG5lj8P2sGsBGAAX14
 p7ndSfLHO/N7gaIYGVWyGT+mGhohCcDjTARxsvqlkvH053d3xsBdVvMOtGCfT4OYzNdxb/yHaMr
 d8E9q66weCPrbsvkxW1wIIA+k0qmSxrEUMhvZQfmGwWfaQ8Fd0OhUUgdBfB6FbyNOWkjD6bxhZC
 3q6XY6q90Y7/Vvuhs12x+RkCi7QZ0Y/O9SQbbIwPDw5Uz7/Ux7olbyUS5stDrk7Rjb7jrC0XWCJ
 b0RN6EDXh/CKu8G7AcSlhlicUsA8YRlHxgPpxJHBgIO1GVc7gWHGAHFWFOc7TtrwazoeibhK/w4
 BAnVU6jJ9eLF/KoQMe9j+m
X-Received: by 2002:a05:7300:2391:b0:36a:12c1:3adb with SMTP id
 5a478bee46e88-389fc941b0cmr1503175eec.20.1797090618857; 
 Sat, 12 Dec 2026 07:50:18 -0800 (PST)
X-Received: by 2002:a05:7300:2391:b0:36a:12c1:3adb with SMTP id
 5a478bee46e88-389fc941b0cmr1503154eec.20.1797090618222; 
 Sat, 12 Dec 2026 07:50:18 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6a2sm8275412eec.9.2026.12.12.07.50.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:50:17 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>, qemu-stable@nongnu.org
Subject: [PATCH 06/11] target/hexagon: fix the QFloat to subnormal IEEE
 rounding
Date: Sat, 12 Dec 2026 07:50:01 -0800
Message-Id: <20261212155006.1321281-7-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX0SlYp4lOPUf6
 i5cI0ANfNOWuPnQByfKckLVkijnIOnXsdNX1bnfWdH7j7pOoMuHguTIg9rgSjMNtHe8RpQycoNt
 Z/IANklSQyB9dcX6+cHNdd5P4OkB0p9zFmgh2VaOnxCU8ISnCPeMiy5j67omUHhwM/EadIIBlg8
 Voq+3NUeQmdt26ubPMrb6VQPQN+c395jAmCiFLe04ZGrnwz/g3NUY0P/gMfkwiWC1BZHnawuRin
 fXUe6wmIP9X5iu4CiJ1H0VkcpYH0/aWATFsPvu59Ie2b9gUrBtrbrtIk+vhx94pSezKJjoDHFhZ
 ACsQatGdbIe4edIZ0zDxLgJrUuoJTxWyXPHfp3jqt5g+CQObN3n3TtA1SboScGnCzU21YobGf7t
 yinBRuKnbPL3+YcNwdM9uF6tWRTUjd9yjpi6Iag1GrDuG499z+NmrMvKPXno+dTUWV8lQWW5KyW
 IWeVYaNG8IrAshEiFvQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1d6d3b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=XlqMzNI90IaST6dDl3sA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: 39CZ8pPyL4vDm0XDYZdpDvY-q__CH4Vg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX4i298kr9l3rg
 bckNdxBBhptnKIMpHE43TW+Ci+BUSNC1O7HXx4DzRntv5dO3XijuoxrJLJE9LH8XHbiKmxuh8I9
 P0KAgsHYDNAaogEm7HqMwFbnAQPnWd0=
X-Proofpoint-ORIG-GUID: 39CZ8pPyL4vDm0XDYZdpDvY-q__CH4Vg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120062
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

QW4gaW5leGFjdCBxZiB2YWx1ZSB3aXRoIFIgc2V0IHdhcyBudWRnZWQgdGhlIHdyb25nIHdheSwg
c28gYSB0aWUgb2YgYQpkZW5vcm1hbCBJRUVFIHJlc3VsdCByb3VuZGVkIHRoZSB3cm9uZyB3YXku
CgpGaXhlczogMjYzM2RhMWUxMjdmICgidGFyZ2V0L2hleGFnb246IGFkZCB0aGUgUUZsb2F0IGxv
Z2ljIikKQ2M6IHFlbXUtc3RhYmxlQG5vbmdudS5vcmcKU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2Fp
biA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhhZ29uL21tdmVj
L2h2eF9xZmxvYXQuYyB8ICA3ICsrKy0KIHRlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF9leHQuYyAg
ICB8ICA4ICsrKy0tCiB0ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMgICAgfCA1OSArKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrCiAzIGZpbGVzIGNoYW5nZWQsIDcwIGluc2VydGlv
bnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vbW12ZWMv
aHZ4X3FmbG9hdC5jIGIvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X3FmbG9hdC5jCmluZGV4IDE4
NzcwY2YxM2Y4Li5mODY1YzRlODFkZSAxMDA2NDQKLS0tIGEvdGFyZ2V0L2hleGFnb24vbW12ZWMv
aHZ4X3FmbG9hdC5jCisrKyBiL3RhcmdldC9oZXhhZ29uL21tdmVjL2h2eF9xZmxvYXQuYwpAQCAt
MTcyLDcgKzE3MiwxMiBAQCBzdGF0aWMgdm9pZCBxZmxvYXRfYXBwbHlfaW5leGFjdChGbG9hdFBh
cnRzNjQgKnBhcnRzLCB1aW50OF90IGV4dCkKICAgICAgICAgISEobHJlcSAmIExSRVFfUikgPT0g
ISEobHJlcSAmIExSRVFfUSkpIHsKICAgICAgICAgcmV0dXJuOwogICAgIH0KLSAgICBpZiAoIXBh
cnRzLT5zaWduKSB7CisgICAgLyoKKyAgICAgKiBSIHNldCBtZWFucyB0aGUgc3RvcmVkIHNpZ25p
ZmljYW5kIHdhcyByb3VuZGVkIHVwLCBzbyB0aGUgZXhhY3QgdmFsdWUKKyAgICAgKiBpcyBiZWxv
dyBpdDsgUSBzZXQgbWVhbnMgaXQgd2FzIHJvdW5kZWQgZG93bi4gIE51ZGdlIHRoZSBtYWduaXR1
ZGUKKyAgICAgKiB0aGUgbWF0Y2hpbmcgd2F5LgorICAgICAqLworICAgIGlmIChwYXJ0cy0+c2ln
biA9PSAhIShscmVxICYgTFJFUV9SKSkgewogICAgICAgICBwYXJ0cy0+ZnJhYyB8PSAxOwogICAg
IH0gZWxzZSBpZiAoLS1wYXJ0cy0+ZnJhYyA8IChVSU5UNjRfQygxKSA8PCA2MykpIHsKICAgICAg
ICAgcGFydHMtPmZyYWMgPSBwYXJ0cy0+ZnJhYyA8PCAxIHwgMTsKZGlmZiAtLWdpdCBhL3Rlc3Rz
L3RjZy9oZXhhZ29uL3FmbG9hdF9leHQuYyBiL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF9leHQu
YwppbmRleCA3MGJmODQxM2Q0YS4uOGI3YWY3YzNhNmMgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3RjZy9o
ZXhhZ29uL3FmbG9hdF9leHQuYworKysgYi90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfZXh0LmMK
QEAgLTIsOSArMiwxMCBAQAogICogUmVzdWx0cyBvZiB0aGUgUUZsb2F0IGFyaXRobWV0aWMgb2Yg
djc5IGFuZCBsYXRlciwgd2hvc2UgcWYzMiBhbmQgcWYxNgogICogdmFsdWVzIGNhcnJ5IGV4dGVu
c2lvbiBiaXRzIHRoYXQgbWFrZSB0aGVpciByb3VuZGluZyBleGFjdC4KICAqCi0gKiBUaGUgY2Fz
ZXMgY2hlY2sgdGhlIHNpZ24gb2YgYSB6ZXJvLCB0aGUgZXhwb25lbnQgb2YgYSB6ZXJvIGFuZCB0
aGUgcm91bmRpbmcKLSAqIG9mIGFuIGV4YWN0IG5lZ2F0aXZlIHJlc3VsdC4gIFRoZSB0ZXN0IG11
c3QgYmUgcnVuIG9uIGEgdjc5IG9yIGxhdGVyIENQVToKLSAqIHRoZSByZXN1bHRzIG9mIHRoZSBl
YXJsaWVyIG9uZXMgZGlmZmVyLgorICogVGhlIGNhc2VzIGNoZWNrIHRoZSBzaWduIG9mIGEgemVy
bywgdGhlIGV4cG9uZW50IG9mIGEgemVybywgdGhlIHJvdW5kaW5nCisgKiBvZiBhbiBleGFjdCBu
ZWdhdGl2ZSByZXN1bHQgYW5kIHRoZSByb3VuZGluZyBvZiBhIGRlbm9ybWFsIElFRUUgcmVzdWx0
LiAgVGhlCisgKiB0ZXN0IG11c3QgYmUgcnVuIG9uIGEgdjc5IG9yIGxhdGVyIENQVTogdGhlIHJl
c3VsdHMgb2YgdGhlIGVhcmxpZXIgb25lcworICogZGlmZmVyLgogICoKICAqIENvcHlyaWdodCAo
YykgUXVhbGNvbW0gVGVjaG5vbG9naWVzLCBJbmMuIGFuZC9vciBpdHMgc3Vic2lkaWFyaWVzLgog
ICogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb3ItbGF0ZXIKQEAgLTExNyw2ICsx
MTgsNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHsKICAgICB7IDIsIDB4MDAwMDAwMDAsIDB4YmY4
MDAwMDAsIDB4ODAwMDAwMDAgfSwKICAgICB7IDIsIDB4MDAwMDAwMDAsIDB4M2Y4MDAwMDAsIDB4
MDAwMDAwMDAgfSwKICAgICB7IDIsIDB4ODAwMDAwMDAsIDB4YmY4MDAwMDAsIDB4MDAwMDAwMDAg
fSwKKyAgICB7IDIsIDB4M2U4N2FkMzAsIDB4MDA1MTYzZmUsIDB4MDAxNTkxNjUgfSwKICAgICB7
IDAsIDB4M2Y4MDAwMDAsIDB4YzAwMDAwMDAsIDB4YmY4MDAwMDAgfSwKICAgICB7IDAsIDB4YzAw
MDAwMDAsIDB4MDAwMDAwMDAsIDB4YzAwMDAwMDAgfSwKICAgICB7IDMsIDB4YmY4MDAwMDAsIDB4
M2Y4MDAwMDAsIDB4YzAwMDAwMDAgfSwKZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9oZXhhZ29uL3Fm
bG9hdF92ODEuYyBiL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYwppbmRleCA3Mjc1ZTc0
Y2IxYy4uMDEzZDg1OGEyMDggMTAwNjQ0Ci0tLSBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92
ODEuYworKysgYi90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKQEAgLTQyMCw2ICs0MjAs
NjQgQEAgc3RhdGljIHZvaWQgdGVzdF9xZl9lbmNvZGluZyh2b2lkKQogICAgIH0KIH0KIAorLyoK
KyAqIENvbnZlcnQgYSBxZjMyIHdpdGggdGhlIGdpdmVuIHNpZ25pZmljYW5kLCBleHBvbmVudCBh
bmQgZXh0ZW5zaW9uIGJpdHMKKyAqIHRvIHNmLiAgVGhlIGV4dGVuc2lvbiBiaXRzIGFyZSB0aGUg
USwgRSwgUiBhbmQgTCBiaXRzLCBpbiB0aGF0IG9yZGVyIGZyb20KKyAqIHRoZSBsZWFzdCBzaWdu
aWZpY2FudC4KKyAqLworc3RhdGljIHZvaWQgcWYzMl9leHRfdG9fc2YodWludDMyX3QgcWYsIHVp
bnQzMl90IGV4dCwgSFZYX1ZlY3RvciAqcmVzdWx0KQoreworICAgIE1NVmVjdG9yIGJpdHM7CisK
KyAgICBmb3IgKGludCBpID0gMDsgaSA8IE1BWF9WRUNfU0laRV9CWVRFUzsgaSsrKSB7CisgICAg
ICAgIGJpdHMudWJbaV0gPSAoZXh0ID4+IChpICUgNCkpICYgMTsKKyAgICB9CisgICAgYXNtIHZv
bGF0aWxlKAorICAgICAgICAidjEgPSB2bWVtdSglW2JpdHNdKVxuIgorICAgICAgICAidjIgPSB2
c3BsYXQoJVtxZl0pXG4iCisgICAgICAgICJ2My54ID0gdnNldHFmZXh0KHYxLCAlW21hc2tdKVxu
IgorICAgICAgICAidjQgPSB2bWVyZ2UodjMueCwgdjIudylcbiIKKyAgICAgICAgInY1LnNmID0g
djQucWYzMlxuIgorICAgICAgICAidm1lbXUoJVtvdXRdKSA9IHY1XG4iCisgICAgICAgIDoKKyAg
ICAgICAgOiBbYml0c10gInIiKCZiaXRzKSwgW3FmXSAiciIocWYpLCBbbWFza10gInIiKC0xKSwg
W291dF0gInIiKHJlc3VsdCkKKyAgICAgICAgOiAidjEiLCAidjIiLCAidjMiLCAidjQiLCAidjUi
LCAibWVtb3J5Iik7Cit9CisKKy8qCisgKiBSb3VuZGluZyBhIHFmMzIgdG8gYSBzdWJub3JtYWwg
c2YuICBUaGUgaW5leGFjdCBiaXQgaXMgUiAhPSBRLCBhbmQgdGhlCisgKiBudW1iZXIgaXMgYSBs
aXR0bGUgbGVzcyB0aGFuIHRoZSBvbmUgaXRzIHNpZ25pZmljYW5kIHNheXMgaWYgUiBpcyBzZXQg
YW5kCisgKiBhIGxpdHRsZSBtb3JlIG90aGVyd2lzZSwgd2hpY2ggbWF0dGVycyB3aGVuIGl0J3Mg
YXQgYSB0aWUuCisgKi8KK3N0YXRpYyB2b2lkIHRlc3RfcWYzMl90b19zZl9zdWJub3JtYWwodm9p
ZCkKK3sKKyAgICBzdGF0aWMgY29uc3Qgc3RydWN0IHsKKyAgICAgICAgdWludDMyX3QgcWYsIGV4
dCwgc2Y7CisgICAgfSBjYXNlc1tdID0geworICAgICAgICB7IDB4NTU1NTU2ZmYsIDB4MCwgMHgw
MDJhYWFhYiB9LAorICAgICAgICB7IDB4NTU1NTU2ZmYsIDB4MSwgMHgwMDJhYWFhYiB9LAorICAg
ICAgICB7IDB4NTU1NTU2ZmYsIDB4NCwgMHgwMDJhYWFhYiB9LAorICAgICAgICB7IDB4NTU1NTU2
ZmYsIDB4YywgMHgwMDJhYWFhYiB9LAorICAgICAgICB7IDB4NTU1NTU2ZmYsIDB4ZCwgMHgwMDJh
YWFhYyB9LAorICAgICAgICB7IDB4YWFhYWFjZmYsIDB4NCwgMHg4MDJhYWFhYSB9LAorICAgICAg
ICB7IDB4YWFhYWFjZmYsIDB4OCwgMHg4MDJhYWFhYSB9LAorICAgICAgICB7IDB4YWFhYWFjZmYs
IDB4YywgMHg4MDJhYWFhYSB9LAorICAgICAgICB7IDB4MDA4MDAwZmYsIDB4YywgMHgwMDAwNDAw
MCB9LAorICAgICAgICB7IDB4ODAwMDAwZmYsIDB4YywgMHg4MDQwMDAwMCB9LAorICAgICAgICB7
IDB4NTU1NTU3ZmMsIDB4YywgMHgwMDA1NTU1NSB9LAorICAgICAgICB7IDB4YWFhYWFiZmQsIDB4
YywgMHg4MDBhYWFhYiB9LAorICAgIH07CisKKyAgICBmb3IgKGludCBpID0gMDsgaSA8IEFSUkFZ
X1NJWkUoY2FzZXMpOyBpKyspIHsKKyAgICAgICAgSFZYX1ZlY3RvciByZXN1bHQ7CisKKyAgICAg
ICAgcWYzMl9leHRfdG9fc2YoY2FzZXNbaV0ucWYsIGNhc2VzW2ldLmV4dCwgJnJlc3VsdCk7Cisg
ICAgICAgIG1lbWNweShvdXRwdXQsICZyZXN1bHQsIHNpemVvZihyZXN1bHQpKTsKKyAgICAgICAg
ZXhwZWN0X3coMCwgY2FzZXNbaV0uc2YpOworICAgICAgICBjaGVja19vdXRwdXRfdyhfX0xJTkVf
XywgMSk7CisgICAgfQorfQorCiBpbnQgbWFpbigpCiB7CiAgICAgdGVzdF9xZjE2KCk7CkBAIC00
MjgsNiArNDg2LDcgQEAgaW50IG1haW4oKQogICAgIHRlc3RfcWYzMl9iZl9jb252ZXJzaW9uKCk7
CiAgICAgdGVzdF9xZl96ZXJvX25lZ2F0aXZlKCk7CiAgICAgdGVzdF9xZl9lbmNvZGluZygpOwor
ICAgIHRlc3RfcWYzMl90b19zZl9zdWJub3JtYWwoKTsKICAgICB0ZXN0X3Zjb252X3FmMTZfZjgo
KTsKICAgICB0ZXN0X3Zjb252X2Y4X3FmMTYoKTsKIAotLSAKMi4zNC4xCgo=

