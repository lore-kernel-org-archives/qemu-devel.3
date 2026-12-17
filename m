Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F7E606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvRYo9bi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qg0l/Vjy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0tB-0003W7-I6; Wed, 16 Dec 2026 21:06:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0t1-0003Da-GO
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:29 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sy-0002rx-HB
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:27 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNu8lr3099089
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VZ3a1yxqAFC5+pqAW0n0Zi53VC3xWdn+lwImERsPoXU=; b=hvRYo9biyp9u5iI1
 Ye73L/esJv1Ftt6RBe+Ta199BXyzy4ghAX9VaUxJLjwODBJ5RQnRsmvi3sGv0tm4
 Jcn8LjrJ9niF6x7dBrXx79E+3+e10CZ0XdlmhBMjvSWdCl+jdiEY3E4IrVJiz8At
 Mped8YCp7dp2s6l49baHvx5TCSTzHLZfaiOxHEvUJyJcOWTfLiVq8VPkssyyBf4D
 rSOtQLjsuFxh40vSGZYJoWlNoMP7rz3gY0jdzwe7WZpAp7kCUt+WKVHHDFfU2sBm
 o6CQPSYETllJ5vkfogm+W2LnryEbNuLyxXLtPbnGMP8G5BkvaUvyOyIXceC6Oa0U
 BQYbuw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse73e6d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:12 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38a486ff73aso712307eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473172; x=1798077972; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VZ3a1yxqAFC5+pqAW0n0Zi53VC3xWdn+lwImERsPoXU=;
 b=Qg0l/Vjy1kUGZKiQABswk84CgZKZ0Ga37ehXrtIP9YCeuTqTils9taccrdy4QdNPLS
 F5F1NBCNVjUr0awb85QOwc0MKeONqP9cmGbQuGhoTYu6JaGQzqAN+89+LE5qZMosS/nM
 eFs7opXGXQq9MkqTH3b4ndBT2ft8kdAW183GMPl7mhjrIdw/DdW14fcT0V0CWB3Nlxqq
 /SLQIYgW3S5HHvR5q1bF18QiQUaP9oQh3no68tSBfBK2Wt7nDjJmxNIVthXSCxccObwa
 ED+ZTU0h2Ks2gExE9FC+7EKjVAAERF1sTWXyONGfCoSUILvFilCUxC4UUC1su7U45y3s
 5D5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473172; x=1798077972;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VZ3a1yxqAFC5+pqAW0n0Zi53VC3xWdn+lwImERsPoXU=;
 b=SArNxokLmH4Tv2IL6uvGQDbSrSO7m0YfjzSvtPIFtZJ2TOLdZRpe+5mz9dERlNWIjf
 p7B1fN4eoc3+Rk95EwN0pv+jeIfAPnHaoEudYOGRNB7UX18P8VD81bNCzfs/bxwxXrVk
 rEH2hpb0O/3yfJOf+1Lr1Lk0UiXV1+ZSSmXMytGWj5y+8ra5RC+1KtltEYfXwAFG+WGv
 xg01W1XEqmakT8cfpuREiPCDB+RmTf6f4uDSOhC+G6nK3VmDKulIDeZr+DCahdrOX/3c
 W2VrPkb/xMZvbOM/TeZLydBya1y1DLSpQ4Ev+hF8TZUfVNQl3W2yo38aSnX1xQzBiD3p
 PZ3Q==
X-Gm-Message-State: AB4q+uGbtfWi30f0iUhnZ+BHeNwSlulkqOCcpsRkK3PPaoaGHLzOYkju
 2r6A6bKKsxBkr6//W67bL1b74jFXzwn4CU6CmRX4DcNFZ9tvd48orZ6bXb7mUMgY1PpuB3Xl2rO
 +ktWHG0E4zVEeNwp/IKWTmqr34JeCYYUb3fDIkCV41jkI6Jpy9XjioAFPhTDyvQB8ug==
X-Gm-Gg: AZFdTZeyKhaXJJ+dDjlqExIBf4iB93tQeZzxt4x6DkXwiEHOObGjzV8pVkZirTbYTR+
 9WpxJP+z0aY7logsdZirjpj6L0NGoOP2+xhaA9bdUysxdhWZCBAjL5p7hInb8K0R7MR2JPH1xuH
 GCqojLhNs61VmPy9TGt3CQP/uMRJYGcohAm0SXJvAkH3rYNMjYCZEdUIeNnYL9Hdix/sPAoSQSq
 955tNfRiyUQySI2imrTt2Mi/fr2gGG7eMfN1hsiH25gBPY5Gw72steg+ey0h6zvOtk2/5Uqco8O
 8ywvOEkldebsjbR4C98k/Rs4DDXBKPOkAO700F8WOPjG8rR7Tjw38MJZuQwFbbcVnbdQXs+FPBX
 KxNs4iFf1qiBUao66CKzXO4lTQbSHAs2PPjdHCG2Tl9DR7Nue/yuHBnmhaitFW0om8mpAwGBBnS
 LFsV9o0QP2dOhPPRPDZtR3f8qxBa41LSk2
X-Received: by 2002:a05:693c:2d94:b0:369:21a:dcca with SMTP id
 5a478bee46e88-38a7259e598mr320145eec.10.1797473171587; 
 Wed, 16 Dec 2026 18:06:11 -0800 (PST)
X-Received: by 2002:a05:693c:2d94:b0:369:21a:dcca with SMTP id
 5a478bee46e88-38a7259e598mr320119eec.10.1797473171128; 
 Wed, 16 Dec 2026 18:06:11 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.06.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:06:10 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 35/35] docs: update docs to refer to minivm
Date: Wed, 16 Dec 2026 18:05:03 -0800
Message-Id: <20261217020503.579134-36-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX719vdV9HwTiL
 RZwagDF3uoHpDVBjP1a/p3lMkF8h6S4htAes1aSVDlAAA1yYO/gtibqq24LQAgUtoeTwvr3g+ZU
 m7QmWSUdZlPYEzeN8yW82jhMUU43o0E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX7ZfjBqfuultU
 chR0xrU3+ItOygRcSU+2DqrJBrWngmfWHDrMVqaS0/ZdVXc6RgFv1ivXjJrNAREdrnfC1tZWq1k
 RmBepFpRXjOlSiHnt12MnkCOFwoVruxQJTsOWPOCEYZdP0a2r/EtkdocKFa3UDvUUE0tC1cVQT9
 7J1EP1usPhhncUCS1y+a6xk/eYlrAbbIYFOq8hsXRxJzRLOFc1GmmZTHVkJcXI1cMf3IAc2V0VQ
 jeBCABupFHsHcNX6FnODQeNSVamMZgj1gaD3df2Yxx89xNXtPL7/zw1F0DZWYsgGVyi9EI1k0ty
 vIres/hX1d1W2ClucBxlemeMLWYeWjaCLz1nT4I6flw6yOm5QJHlDk6hg07e+rVvgVKss8sUlaG
 OdpwKxLBgr6d0I2qqzaNTeTAReSj1slWDd8iizpKIpfgFH1SpWMoMiNM6yeSuu9uDtPuFssH9Np
 Ka72jrT7hdc7DucFsFA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b234394 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=VYCQPCJIAP-myWBr9oQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 9WbtSCqA_pEQUGAqXHldC8uTCEzQhQxQ
X-Proofpoint-GUID: 9WbtSCqA_pEQUGAqXHldC8uTCEzQhQxQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170008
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJvdXZpZXJAb3NzLnF1YWxj
b21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNv
bW0uY29tPgotLS0KIGRvY3Mvc3lzdGVtL2hleGFnb24vY2RzcC5yc3QgICAgICAgICAgICAgIHwg
IDkgKysrKystLS0tCiBkb2NzL3N5c3RlbS9oZXhhZ29uL29wZXJhdGluZy1zeXN0ZW1zLnJzdCB8
IDIzICsrKysrKysrKysrKysrKysrKystLS0tCiAyIGZpbGVzIGNoYW5nZWQsIDI0IGluc2VydGlv
bnMoKyksIDggZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9zeXN0ZW0vaGV4YWdvbi9j
ZHNwLnJzdCBiL2RvY3Mvc3lzdGVtL2hleGFnb24vY2RzcC5yc3QKaW5kZXggMzU1NmQ4YThhYTAu
LjRhODA5MThmZDE3IDEwMDY0NAotLS0gYS9kb2NzL3N5c3RlbS9oZXhhZ29uL2Nkc3AucnN0Cisr
KyBiL2RvY3Mvc3lzdGVtL2hleGFnb24vY2RzcC5yc3QKQEAgLTM2LDEyICszNiwxNSBAQCB3aGVu
IHJ1bm5pbmcgYW4gdW5pbnN0YWxsZWQgYnVpbGQuCiAgICAgIC0gYGAweGEwMDAwMDAwYGAKICAg
ICAgLSBgYHNhODc5N3BfbnNwMGBgCiAKLWBgaGV4YWdvbl9sb2FkbGludXhfPHN1ZmZpeD5gYAor
YGBoZXhhZ29uX2xvYWRsaW51eF88c3VmZml4PmBgLCBgYGhleGFnb25fbWluaXZtXzxzdWZmaXg+
YGAKICAgQm9vdHMgYSBndWVzdCBvcGVyYXRpbmcgc3lzdGVtIHdyaXR0ZW4gZm9yIHRoZSBIZXhh
Z29uIFZNIGludGVyZmFjZS4KLSAgRGVzcGl0ZSB0aGUgbmFtZSwgaXQgaXMgbm90IHNwZWNpZmlj
IHRvIExpbnV4LiBIMiBzdGFydHMgdGhlIGd1ZXN0IGZyb20KKyAgRGVzcGl0ZSB0aGUgbmFtZSwg
aXQgaXMgbm90IHNwZWNpZmljIHRvIExpbnV4LiBIMi9taW5pdm0gc3RhcnQgdGhlIGd1ZXN0IGZy
b20KICAgYW4gaW1hZ2UgdGhhdCBRRU1VIGhhcyBwbGFjZWQgYXQgdGhlIGBgLWtlcm5lbGBgIGFk
ZHJlc3MgaW4gdGhlIHRhYmxlCiAgIGFib3ZlLgogCisgIEZvciBtb3JlIGluZm8gb24gbWluaXZt
LCBzZWUgPGh0dHBzOi8vZ2l0aHViLmNvbS9xdWFsY29tbS9oZXhhZ29uTVZNPi4KKyAgRm9yIG1v
cmUgaW5mbyBvbiBIMiwgc2VlIDxodHRwczovL2dpdGh1Yi5jb20vcXVhbGNvbW0vaGV4YWdvbi1o
eXBlcnZpc29yPi4KKwogYGBoZXhhZ29uX2Jvb3Rlcl88c3VmZml4PmBgCiAgIFJ1bnMgSDIgdXNl
ciBwcm9ncmFtcy4gIFRoZSBib290ZXIgY3JlYXRlcyBhIFZNLCBsb2FkcyBhIHByb2dyYW0KICAg
dGhhdCBpdCByZWFkcyBmcm9tIHRoZSBob3N0IHRocm91Z2ggc2VtaWhvc3RpbmcsIGFuZCB3YWl0
cyBmb3IgdGhlCkBAIC01Myw1ICs1NiwzIEBAIHdoZW4gcnVubmluZyBhbiB1bmluc3RhbGxlZCBi
dWlsZC4KIAogICBQcm9ncmFtcyBhcmUgbG9hZGVkIGF0IGBgMHhhMjAwMDAwMGBgIGJ5IGRlZmF1
bHQ7IHRoZSBib290ZXIncwogICBgYC0tZ3Vlc3RfYmFzZWBgIG9wdGlvbiBjaGFuZ2VzIHRoaXMg
KGBgYXJnPS0taGVscGBgIGxpc3RzIGl0cyBvcHRpb25zKS4KLQotICBGb3IgbW9yZSBpbmZvLCBz
ZWUgPGh0dHBzOi8vZ2l0aHViLmNvbS9xdWFsY29tbS9oZXhhZ29uLWh5cGVydmlzb3I+LgpkaWZm
IC0tZ2l0IGEvZG9jcy9zeXN0ZW0vaGV4YWdvbi9vcGVyYXRpbmctc3lzdGVtcy5yc3QgYi9kb2Nz
L3N5c3RlbS9oZXhhZ29uL29wZXJhdGluZy1zeXN0ZW1zLnJzdAppbmRleCBjNjRhZjI4ZTFmNS4u
OTYwZTZhN2ZkZDQgMTAwNjQ0Ci0tLSBhL2RvY3Mvc3lzdGVtL2hleGFnb24vb3BlcmF0aW5nLXN5
c3RlbXMucnN0CisrKyBiL2RvY3Mvc3lzdGVtL2hleGFnb24vb3BlcmF0aW5nLXN5c3RlbXMucnN0
CkBAIC00LDEwICs0LDEwIEBAIEJvb3RpbmcgZ3Vlc3Qgb3BlcmF0aW5nIHN5c3RlbXMKID09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT0KIAogSGV4YWdvbiBWTSBndWVzdHMgcmVxdWlyZSBh
IEhleGFnb24gVk0gaG9zdC4gUUVNVSBzaGlwcyBib2FyZC1zcGVjaWZpYwotaG9zdCBmaXJtd2Fy
ZSBpbiBgYHBjLWJpb3NgYC4gR3Vlc3Qgb3BlcmF0aW5nIHN5c3RlbXMgYm9vdCB3aXRoIHRoZQot
YGBoZXhhZ29uX2xvYWRsaW51eF8qYGAgaW1hZ2VzOyB0aGUgYGBoZXhhZ29uX2Jvb3Rlcl8qYGAg
aW1hZ2VzIHJ1biBIMgotdXNlciBwcm9ncmFtcyBpbnN0ZWFkIChzZWUgOmRvYzpgY2RzcGApLiBT
ZWxlY3QgYSBtYXRjaGluZyBtYWNoaW5lLAotZmlybXdhcmUsIGFuZCBndWVzdCBtZW1vcnkgbGF5
b3V0IGZyb20gOmRvYzpgY2RzcGAuCitob3N0IGZpcm13YXJlIGluIGBgcGMtYmlvc2BgLiBHdWVz
dCBvcGVyYXRpbmcgc3lzdGVtcyBsaWtlIGxpbnV4IGFuZAorWmVwaHlyIGNhbiBib290IHdpdGgg
dGhlIGBgaGV4YWdvbl9taW5pdm1fKmBgIG9yIGBgaGV4YWdvbl9sb2FkbGludXhfKmBgIGltYWdl
cy4KK1RoZSBgYGhleGFnb25fYm9vdGVyXypgYCBpbWFnZXMgcnVuIEgyIHVzZXIgcHJvZ3JhbXMg
KHNlZSA6ZG9jOmBjZHNwYCkuCitTZWxlY3QgYSBtYXRjaGluZyBtYWNoaW5lLCBmaXJtd2FyZSwg
YW5kIGd1ZXN0IG1lbW9yeSBsYXlvdXQgZnJvbSA6ZG9jOmBjZHNwYC4KIAogTGludXgKIC0tLS0t
CkBAIC0yOSw2ICsyOSwyMSBAQCBpbiBRRU1VJ3MgRFRCOyB0aGUgZ3Vlc3QgYW5kIGl0cyBWTSBo
b3N0IGRldGVybWluZSBob3cgdGhvc2UgYXJndW1lbnRzCiBhcmUgY29uc3VtZWQuIEFkZCBhbnkg
cGxhdGZvcm0tc3BlY2lmaWMgbWVtb3J5IG9yIGRlbGF5LWNhbGlicmF0aW9uCiBwYXJhbWV0ZXJz
IHJlcXVpcmVkIGJ5IHRoZSBrZXJuZWwgaW1hZ2UuCiAKK21pbml2bQorLS0tLS0tCisKK2BgbWlu
aXZtYGAgaXMgYW5vdGhlciBIZXhhZ29uIFZNIGhvc3QgZmlybXdhcmUuICBRRU1VIHNoaXBzIGEK
K21hY2hpbmUtc3BlY2lmaWMgbWluaXZtIGltYWdlIGZvciBlYWNoIHN1cHBvcnRlZCBEU1AgbWFj
aGluZTsgdXNlIGl0IHdpdGgKK3RoZSBzYW1lIGBgLWtlcm5lbGBgLCBgYC1pbml0cmRgYCwgYW5k
IGBgLWFwcGVuZGBgIG9wdGlvbnMgYXMgSDIgbG9hZGxpbnV4LgorRm9yIGV4YW1wbGUsIGJvb3Qg
TGludXggb24gdGhlIFFDUzY0OTAgQ0RTUCB3aXRoOgorCisuLiBjb2RlLWJsb2NrOjogc2gKKwor
ICAgIHFlbXUtc3lzdGVtLWhleGFnb24gLU0gcWNzNjQ5MC1jZHNwIC1kaXNwbGF5IG5vbmUgLXNl
cmlhbCBzdGRpbyBcCisgICAgICAgIC1iaW9zIGhleGFnb25fbWluaXZtX3FjczY0OTBfY2RzcCBc
CisgICAgICAgIC1rZXJuZWwgLi92bWxpbnV4IC1pbml0cmQgLi9pbml0cmFtZnMuY3Bpby5neiBc
CisgICAgICAgIC1hcHBlbmQgImNvbnNvbGU9dHR5QU1BMCByZGluaXQ9L2luaXQiCisKIEd1ZXN0
IG9wZXJhdGluZyBzeXN0ZW1zIG9uIHZpcnQKIC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tCiAKLS0gCjIuMzQuMQoK

