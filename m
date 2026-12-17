Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B91606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JYeeLxnK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qhxeth+M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sG-0002iY-TF; Wed, 16 Dec 2026 21:05:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s4-0002cm-SB
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s2-0007t3-Jh
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:28 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNtpva1361481
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cZK+mnVCxLVyVyL8x/8w9zfuLUHBbhh3luLFdY+fMEk=; b=JYeeLxnKFxXTExRc
 FfX4XuTg8ZrGXIpt8FAS7123LCA/NejUvBzkGlEGSaj86qObC5FNlG6XDKIyImxS
 +tjOuajhhj8uinUHStEJ7TGyOO0nGx4hZ1S9ycRHyBbj5Cwven9CpdKEEDY5ivQk
 /3OMfIPYrpQoqxtLGdSpZ6LTLrqNnh9Twlb3APfk7Slduh+O21NFS+zwrE1lsIVo
 Vdxr/MWR72Xe+D38Wr9Mvs+Wetcu58qP7ECuHHMLqDsyedDvPx7e/OHPehJpsIlM
 iZ7W40KkM4K1H6HdZVJ5abxK5ONM2uoyl8VgehgdvrQpb0sZsai582Tnj6FF3Dxk
 AUxAkA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhyt3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:24 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-382af5cfc58so496708eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473124; x=1798077924; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cZK+mnVCxLVyVyL8x/8w9zfuLUHBbhh3luLFdY+fMEk=;
 b=Qhxeth+Mj9MJmJdo8BedzugqpPDRARDDA1zCVIfDrzpGGnEo9xUEIDS0UId+7TNK3l
 d0Pj7PAoYZMq8p6Q23QLgbo1azdTLGDgFREtp671KykAPRzfNxw88R3FKzxtDKaLPlaC
 j6jdXqTcf3f3wgVv6PJIit281d+PpxMxw+XQ7nhr3HM7esoedvVc5A3UShetvng6ObX2
 LP30IpOxWCMxv0/p07AUjXS32FMqOYH1GBJlL/fqcp50WkXjQasCdt5G3dsx1b0SkcGT
 yr0nnEtdTrZ9BiNOyeT8rdwQbleCEcTEx9wdr8RUlthbILWG2kXrg3sNgYQYKbl5nN31
 GiWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473124; x=1798077924;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cZK+mnVCxLVyVyL8x/8w9zfuLUHBbhh3luLFdY+fMEk=;
 b=2zV/PM9Nss55zMH+ZdOGcd9eOtd9I82JJIzlgu+jK+NwwrCxSpVOOzkycs9ov5Y1hM
 jmtXo7dBbjY5twQveR3mJXF9Slbpw4Px7BemFqF0Cn1nPi1glk2iG1JeRNtBKwvKD0EN
 tOsyn2Ir8Jwi8yp+vq7elfeyA6XEMP7sCdbrYSLFL8GChi8yZeycrO7vKhCCmrjRLzIW
 oawnpSoHMANFnTLn/afB85dcyw6wiZGFkDCmC6DdmYtYKV9rK4RYKBU+nULmlXPIuzbt
 UGKkifpNZqzL1wwHS4sEhjqrPUXK9bMjBOlkNaB/LaBgqJFZ7RA185BtIslxKBGOajO8
 Pjcw==
X-Gm-Message-State: AB4q+uE5kvpzT/MyCKON6fA44KOBxk2+KweRfgeM2A/0OxfpbSF4uNys
 Mz1ii6dvbvdkGz0RtjJXWSX3k6ylIZpH9YV73RIMfiuz0p9xpLgwz76D9ALksp8ivPMM1+YNFlE
 VZZOiBnVtWVa8ZQ7+D9XYVhrD1Tt0lJa4UWjpdT9DF7JzUC7o3Bd17+E6gKY9O6DgvA==
X-Gm-Gg: AZFdTZd4RVl+JCBL8nSBXeOkP2B0Q2vQpL6N49a79Y51cpMumVGCf56Xj25bNcRAKmQ
 zKZeAD6MED/qBDXfp/kvmc9iAPLKE9mtbpq/BomyabQTcyZKDYmvZCK6vXhMGMFsABn+KUfaUB1
 +sQ5AuFXLBWS78thxNTaXD6ORRYRHB6QhRM7msMuZgqUsgQ60bsWdIkn/Lt6B6vbINFRVxR8Vhj
 yaCKhLyt/dIa2a6RhypIroyKrFmn7KPipbzRcG2y2MY6GZ3TqLq0lM3/C7KC0TAs5iG6T2v3/Zo
 l1reaPfLKab77xq6E6n0wu3tuK2DNRYs5oSRNlllGlWM8OaqRo7SiPp1LVqixY/zulxEH+vYxEz
 +oBZQJdUjXCgiMAGbY+iE/UsOkw9pillwPhvM1l1sL2cqaltug0CvNOFCmrFLA7fNXA5Nsy/Hgz
 3q1RlHZh3IYmbwfteyZKWMNR+ieP6+x1XB
X-Received: by 2002:a05:7301:1686:b0:387:49ca:50e5 with SMTP id
 5a478bee46e88-38a725f2a8dmr319969eec.20.1797473124210; 
 Wed, 16 Dec 2026 18:05:24 -0800 (PST)
X-Received: by 2002:a05:7301:1686:b0:387:49ca:50e5 with SMTP id
 5a478bee46e88-38a725f2a8dmr319911eec.20.1797473123597; 
 Wed, 16 Dec 2026 18:05:23 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:21 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, qemu-stable@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 06/35] target/hexagon: fix the QFloat to subnormal IEEE rounding
Date: Wed, 16 Dec 2026 18:04:34 -0800
Message-Id: <20261217020503.579134-7-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: AwkNrhctS93FGrkRlHEj8z4xJq5tr_cu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNyBTYWx0ZWRfX+jRVQbo/dmK0
 OY/v4U47/r4mU31eoiOpoQGKe1Zz93NuHfg07KsW1s0ZULmvJnEda5a4mXmrDMwkg/4G87362vS
 hPmfT/iss6bZ4UFXy2o/kimT16vD/hk=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b234364 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=t3Nh7vqaJTm338KRQswA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNyBTYWx0ZWRfX4p/MSVQSzGo4
 MA5WseEAiLOb5pscBrx3zhD6SyDtJw1XndUMBfpQX7K59n5zM18W6BJ5JS0b5LOtA5A1dSmjTVf
 0O4Q03WpxdOsbDht7YvUAxtY53SfA0EKwmPuNz50A30axlO288WXJ5Mj6307Gz28BEx/mkQrS5x
 xH8C24BadWBAFgnS+wY5Hj4E8hL0IAuhw5JgEfg4H2BWXRJW2vYDJC1qf7QdFPmGMdNgwubZH5r
 zWWmlHpG+aCjVT0rJIpyIC31T5OquklEsjC5fNtSc0h/t4gbZWq3mFNY15/sbrWqDNuZFP+7f9D
 KjyXFln1xeinjoHja9jEtuHZuQQ4eqfdq+JE0gxTzgTeS2wbX93EbHy+BN73MkaSYQnu0u6h0+f
 stiDdPpXg/svjHVMRNgMI35BQ2TwwfgnMIyBkjXXgHEDwMQa/peftVgzj7keDSdZBQAVtA9wLvo
 SbiS0AmCDogBlz3+PdA==
X-Proofpoint-ORIG-GUID: AwkNrhctS93FGrkRlHEj8z4xJq5tr_cu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170007
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
Z2ljIikKQ2M6IHFlbXUtc3RhYmxlQG5vbmdudS5vcmcKUmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJv
dXZpZXIgPHBpZXJyaWNrLmJvdXZpZXJAb3NzLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTog
QnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhh
Z29uL21tdmVjL2h2eF9xZmxvYXQuYyB8ICA3ICsrKy0KIHRlc3RzL3RjZy9oZXhhZ29uL3FmbG9h
dF9leHQuYyAgICB8ICA4ICsrKy0tCiB0ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMgICAg
fCA1OSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAzIGZpbGVzIGNoYW5nZWQsIDcw
IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFn
b24vbW12ZWMvaHZ4X3FmbG9hdC5jIGIvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X3FmbG9hdC5j
CmluZGV4IDE4NzcwY2YxM2Y4Li5mODY1YzRlODFkZSAxMDA2NDQKLS0tIGEvdGFyZ2V0L2hleGFn
b24vbW12ZWMvaHZ4X3FmbG9hdC5jCisrKyBiL3RhcmdldC9oZXhhZ29uL21tdmVjL2h2eF9xZmxv
YXQuYwpAQCAtMTcyLDcgKzE3MiwxMiBAQCBzdGF0aWMgdm9pZCBxZmxvYXRfYXBwbHlfaW5leGFj
dChGbG9hdFBhcnRzNjQgKnBhcnRzLCB1aW50OF90IGV4dCkKICAgICAgICAgISEobHJlcSAmIExS
RVFfUikgPT0gISEobHJlcSAmIExSRVFfUSkpIHsKICAgICAgICAgcmV0dXJuOwogICAgIH0KLSAg
ICBpZiAoIXBhcnRzLT5zaWduKSB7CisgICAgLyoKKyAgICAgKiBSIHNldCBtZWFucyB0aGUgc3Rv
cmVkIHNpZ25pZmljYW5kIHdhcyByb3VuZGVkIHVwLCBzbyB0aGUgZXhhY3QgdmFsdWUKKyAgICAg
KiBpcyBiZWxvdyBpdDsgUSBzZXQgbWVhbnMgaXQgd2FzIHJvdW5kZWQgZG93bi4gIE51ZGdlIHRo
ZSBtYWduaXR1ZGUKKyAgICAgKiB0aGUgbWF0Y2hpbmcgd2F5LgorICAgICAqLworICAgIGlmIChw
YXJ0cy0+c2lnbiA9PSAhIShscmVxICYgTFJFUV9SKSkgewogICAgICAgICBwYXJ0cy0+ZnJhYyB8
PSAxOwogICAgIH0gZWxzZSBpZiAoLS1wYXJ0cy0+ZnJhYyA8IChVSU5UNjRfQygxKSA8PCA2Mykp
IHsKICAgICAgICAgcGFydHMtPmZyYWMgPSBwYXJ0cy0+ZnJhYyA8PCAxIHwgMTsKZGlmZiAtLWdp
dCBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF9leHQuYyBiL3Rlc3RzL3RjZy9oZXhhZ29uL3Fm
bG9hdF9leHQuYwppbmRleCA3MGJmODQxM2Q0YS4uOGI3YWY3YzNhNmMgMTAwNjQ0Ci0tLSBhL3Rl
c3RzL3RjZy9oZXhhZ29uL3FmbG9hdF9leHQuYworKysgYi90ZXN0cy90Y2cvaGV4YWdvbi9xZmxv
YXRfZXh0LmMKQEAgLTIsOSArMiwxMCBAQAogICogUmVzdWx0cyBvZiB0aGUgUUZsb2F0IGFyaXRo
bWV0aWMgb2Ygdjc5IGFuZCBsYXRlciwgd2hvc2UgcWYzMiBhbmQgcWYxNgogICogdmFsdWVzIGNh
cnJ5IGV4dGVuc2lvbiBiaXRzIHRoYXQgbWFrZSB0aGVpciByb3VuZGluZyBleGFjdC4KICAqCi0g
KiBUaGUgY2FzZXMgY2hlY2sgdGhlIHNpZ24gb2YgYSB6ZXJvLCB0aGUgZXhwb25lbnQgb2YgYSB6
ZXJvIGFuZCB0aGUgcm91bmRpbmcKLSAqIG9mIGFuIGV4YWN0IG5lZ2F0aXZlIHJlc3VsdC4gIFRo
ZSB0ZXN0IG11c3QgYmUgcnVuIG9uIGEgdjc5IG9yIGxhdGVyIENQVToKLSAqIHRoZSByZXN1bHRz
IG9mIHRoZSBlYXJsaWVyIG9uZXMgZGlmZmVyLgorICogVGhlIGNhc2VzIGNoZWNrIHRoZSBzaWdu
IG9mIGEgemVybywgdGhlIGV4cG9uZW50IG9mIGEgemVybywgdGhlIHJvdW5kaW5nCisgKiBvZiBh
biBleGFjdCBuZWdhdGl2ZSByZXN1bHQgYW5kIHRoZSByb3VuZGluZyBvZiBhIGRlbm9ybWFsIElF
RUUgcmVzdWx0LiAgVGhlCisgKiB0ZXN0IG11c3QgYmUgcnVuIG9uIGEgdjc5IG9yIGxhdGVyIENQ
VTogdGhlIHJlc3VsdHMgb2YgdGhlIGVhcmxpZXIgb25lcworICogZGlmZmVyLgogICoKICAqIENv
cHlyaWdodCAoYykgUXVhbGNvbW0gVGVjaG5vbG9naWVzLCBJbmMuIGFuZC9vciBpdHMgc3Vic2lk
aWFyaWVzLgogICogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb3ItbGF0ZXIKQEAg
LTExNyw2ICsxMTgsNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHsKICAgICB7IDIsIDB4MDAwMDAw
MDAsIDB4YmY4MDAwMDAsIDB4ODAwMDAwMDAgfSwKICAgICB7IDIsIDB4MDAwMDAwMDAsIDB4M2Y4
MDAwMDAsIDB4MDAwMDAwMDAgfSwKICAgICB7IDIsIDB4ODAwMDAwMDAsIDB4YmY4MDAwMDAsIDB4
MDAwMDAwMDAgfSwKKyAgICB7IDIsIDB4M2U4N2FkMzAsIDB4MDA1MTYzZmUsIDB4MDAxNTkxNjUg
fSwKICAgICB7IDAsIDB4M2Y4MDAwMDAsIDB4YzAwMDAwMDAsIDB4YmY4MDAwMDAgfSwKICAgICB7
IDAsIDB4YzAwMDAwMDAsIDB4MDAwMDAwMDAsIDB4YzAwMDAwMDAgfSwKICAgICB7IDMsIDB4YmY4
MDAwMDAsIDB4M2Y4MDAwMDAsIDB4YzAwMDAwMDAgfSwKZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9o
ZXhhZ29uL3FmbG9hdF92ODEuYyBiL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYwppbmRl
eCA3Mjc1ZTc0Y2IxYy4uMDEzZDg1OGEyMDggMTAwNjQ0Ci0tLSBhL3Rlc3RzL3RjZy9oZXhhZ29u
L3FmbG9hdF92ODEuYworKysgYi90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKQEAgLTQy
MCw2ICs0MjAsNjQgQEAgc3RhdGljIHZvaWQgdGVzdF9xZl9lbmNvZGluZyh2b2lkKQogICAgIH0K
IH0KIAorLyoKKyAqIENvbnZlcnQgYSBxZjMyIHdpdGggdGhlIGdpdmVuIHNpZ25pZmljYW5kLCBl
eHBvbmVudCBhbmQgZXh0ZW5zaW9uIGJpdHMKKyAqIHRvIHNmLiAgVGhlIGV4dGVuc2lvbiBiaXRz
IGFyZSB0aGUgUSwgRSwgUiBhbmQgTCBiaXRzLCBpbiB0aGF0IG9yZGVyIGZyb20KKyAqIHRoZSBs
ZWFzdCBzaWduaWZpY2FudC4KKyAqLworc3RhdGljIHZvaWQgcWYzMl9leHRfdG9fc2YodWludDMy
X3QgcWYsIHVpbnQzMl90IGV4dCwgSFZYX1ZlY3RvciAqcmVzdWx0KQoreworICAgIE1NVmVjdG9y
IGJpdHM7CisKKyAgICBmb3IgKGludCBpID0gMDsgaSA8IE1BWF9WRUNfU0laRV9CWVRFUzsgaSsr
KSB7CisgICAgICAgIGJpdHMudWJbaV0gPSAoZXh0ID4+IChpICUgNCkpICYgMTsKKyAgICB9Cisg
ICAgYXNtIHZvbGF0aWxlKAorICAgICAgICAidjEgPSB2bWVtdSglW2JpdHNdKVxuIgorICAgICAg
ICAidjIgPSB2c3BsYXQoJVtxZl0pXG4iCisgICAgICAgICJ2My54ID0gdnNldHFmZXh0KHYxLCAl
W21hc2tdKVxuIgorICAgICAgICAidjQgPSB2bWVyZ2UodjMueCwgdjIudylcbiIKKyAgICAgICAg
InY1LnNmID0gdjQucWYzMlxuIgorICAgICAgICAidm1lbXUoJVtvdXRdKSA9IHY1XG4iCisgICAg
ICAgIDoKKyAgICAgICAgOiBbYml0c10gInIiKCZiaXRzKSwgW3FmXSAiciIocWYpLCBbbWFza10g
InIiKC0xKSwgW291dF0gInIiKHJlc3VsdCkKKyAgICAgICAgOiAidjEiLCAidjIiLCAidjMiLCAi
djQiLCAidjUiLCAibWVtb3J5Iik7Cit9CisKKy8qCisgKiBSb3VuZGluZyBhIHFmMzIgdG8gYSBz
dWJub3JtYWwgc2YuICBUaGUgaW5leGFjdCBiaXQgaXMgUiAhPSBRLCBhbmQgdGhlCisgKiBudW1i
ZXIgaXMgYSBsaXR0bGUgbGVzcyB0aGFuIHRoZSBvbmUgaXRzIHNpZ25pZmljYW5kIHNheXMgaWYg
UiBpcyBzZXQgYW5kCisgKiBhIGxpdHRsZSBtb3JlIG90aGVyd2lzZSwgd2hpY2ggbWF0dGVycyB3
aGVuIGl0J3MgYXQgYSB0aWUuCisgKi8KK3N0YXRpYyB2b2lkIHRlc3RfcWYzMl90b19zZl9zdWJu
b3JtYWwodm9pZCkKK3sKKyAgICBzdGF0aWMgY29uc3Qgc3RydWN0IHsKKyAgICAgICAgdWludDMy
X3QgcWYsIGV4dCwgc2Y7CisgICAgfSBjYXNlc1tdID0geworICAgICAgICB7IDB4NTU1NTU2ZmYs
IDB4MCwgMHgwMDJhYWFhYiB9LAorICAgICAgICB7IDB4NTU1NTU2ZmYsIDB4MSwgMHgwMDJhYWFh
YiB9LAorICAgICAgICB7IDB4NTU1NTU2ZmYsIDB4NCwgMHgwMDJhYWFhYiB9LAorICAgICAgICB7
IDB4NTU1NTU2ZmYsIDB4YywgMHgwMDJhYWFhYiB9LAorICAgICAgICB7IDB4NTU1NTU2ZmYsIDB4
ZCwgMHgwMDJhYWFhYyB9LAorICAgICAgICB7IDB4YWFhYWFjZmYsIDB4NCwgMHg4MDJhYWFhYSB9
LAorICAgICAgICB7IDB4YWFhYWFjZmYsIDB4OCwgMHg4MDJhYWFhYSB9LAorICAgICAgICB7IDB4
YWFhYWFjZmYsIDB4YywgMHg4MDJhYWFhYSB9LAorICAgICAgICB7IDB4MDA4MDAwZmYsIDB4Yywg
MHgwMDAwNDAwMCB9LAorICAgICAgICB7IDB4ODAwMDAwZmYsIDB4YywgMHg4MDQwMDAwMCB9LAor
ICAgICAgICB7IDB4NTU1NTU3ZmMsIDB4YywgMHgwMDA1NTU1NSB9LAorICAgICAgICB7IDB4YWFh
YWFiZmQsIDB4YywgMHg4MDBhYWFhYiB9LAorICAgIH07CisKKyAgICBmb3IgKGludCBpID0gMDsg
aSA8IEFSUkFZX1NJWkUoY2FzZXMpOyBpKyspIHsKKyAgICAgICAgSFZYX1ZlY3RvciByZXN1bHQ7
CisKKyAgICAgICAgcWYzMl9leHRfdG9fc2YoY2FzZXNbaV0ucWYsIGNhc2VzW2ldLmV4dCwgJnJl
c3VsdCk7CisgICAgICAgIG1lbWNweShvdXRwdXQsICZyZXN1bHQsIHNpemVvZihyZXN1bHQpKTsK
KyAgICAgICAgZXhwZWN0X3coMCwgY2FzZXNbaV0uc2YpOworICAgICAgICBjaGVja19vdXRwdXRf
dyhfX0xJTkVfXywgMSk7CisgICAgfQorfQorCiBpbnQgbWFpbigpCiB7CiAgICAgdGVzdF9xZjE2
KCk7CkBAIC00MjgsNiArNDg2LDcgQEAgaW50IG1haW4oKQogICAgIHRlc3RfcWYzMl9iZl9jb252
ZXJzaW9uKCk7CiAgICAgdGVzdF9xZl96ZXJvX25lZ2F0aXZlKCk7CiAgICAgdGVzdF9xZl9lbmNv
ZGluZygpOworICAgIHRlc3RfcWYzMl90b19zZl9zdWJub3JtYWwoKTsKICAgICB0ZXN0X3Zjb252
X3FmMTZfZjgoKTsKICAgICB0ZXN0X3Zjb252X2Y4X3FmMTYoKTsKIAotLSAKMi4zNC4xCgo=

