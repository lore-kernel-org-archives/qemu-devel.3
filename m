Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30E3606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ii2YVO5X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fxn8zBCs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYudg-000600-8J; Wed, 02 Dec 2026 19:25:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudb-0005xp-9R
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:27 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudZ-0005lg-2e
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:27 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B305xqK3160901
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 00:25:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VZ3a1yxqAFC5+pqAW0n0Zi53VC3xWdn+lwImERsPoXU=; b=Ii2YVO5XK1NwyWoW
 EoUWntaatvGqyjcRj1MeIj0VSmaYBajM+oCuohZikV4ueFJOstgQovVV5SIckSBO
 0H/U0j1aIWUvT1SjjnXnttWLNwWynaERoS7d8zP1/NX31edVL8eQXwv5+Kib2+90
 NaZB86IOz1vJoJ7+rAVssctlIRqXn5C+2/z38SW1PWJEzv1vuw1FQBNsok3Yc7YB
 dgSuny9QZMkk3PKPh1rGkoynob4h08qKWIe4izje05yWpBeXLt/mjWJsgMkyj7dY
 TaTOM8ortNbiHdA2fg+Ax3zu69WN1/YzZt0+7kJxeOBP72HMi2REX8GZ2WrOXGXj
 2AJUCQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq2vbc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 00:25:23 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386ad819860so12336820eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796257522; x=1796862322; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VZ3a1yxqAFC5+pqAW0n0Zi53VC3xWdn+lwImERsPoXU=;
 b=Fxn8zBCstbrLpOaCdmT1AeIK7r5wyOKksr7hqCuazWod7IyZy4NuzEipJbh61euHo1
 89trGKL/dPt8dHRfl6uQTBIXlDtdM5BvmwcILD3RGEfvfK/2EaiJRVJ1AkHF884QtOBu
 +aSkRs/p6FjAUt3igj0oPspVsVLKYKBHRchq18cFcTansCtTZYDsBGQXsAeXOeGnjw7t
 bekh16kSUyS5L5Q6q1gkEUrlyoHK2NWGCCKarCETqXXrEztYb6kLwO0CAUwM8zZ3O31D
 7hNbYuL9MUNrnZMZyi+8Grh85pLN/G7IQwoySyXjRAuRQeXLJCZSfLQZWMI6+CTXJAG2
 teUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257522; x=1796862322;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VZ3a1yxqAFC5+pqAW0n0Zi53VC3xWdn+lwImERsPoXU=;
 b=oMOA+DwRFlW3+BeuAq94dZa+LwTMt43Z7gYvgW0fSFLSs2NtK28LetWblWL/jmrdur
 fOgPUfEtLi2c8Qx407MB66Xxoxu2sXov+mslToX3Y6JfXUCLdJYlAdzvFdrvjp8r6izR
 40iGkBVdDbb6INc/bv0eAER97/MoUS41zt74zrZJgNEXMl5h8cmqwvbTgAO47Gc24lMZ
 T9aOiociOpkKyUScGMPraXwpfqTHqE78cmPN9/V7y9p/qiHIC+tiGV15O6uyu2pyRfUZ
 fCtVkgI7FVeo7rXMdf+IScANq3+U++aL8gPdsoIJvNmxuweKu/wmGRLPSTYkctHuezJh
 fxsQ==
X-Gm-Message-State: APuU4Z9oaxp7eoikSiXlrfG2lh/Z94WiyxJBidTXyFzlkmcM04+ZDcDh
 /pJgxEDdmBOSvkYwnEp+2xbuKeUQcKrVgEYorYIpcO8L/7RCyJtMT1hyQ0MmalWsokApDDlImoh
 JC8vv4o10zEQHUxA4n0S2Zv6e+ZFFTZr0QcYCHCzt+9NEqaxb48z2dy+8ZZy/QaxXeQ==
X-Gm-Gg: AZFdTZdDsjvF068bvbkBWlxuCfIzTcRglVxBkXGpCYLGlKm0sitB4wFOEZoWm5ONyDe
 UCHslywUy0kKBu1UXYs+fAR86EQwUNviTHPjxOn0dvYGJf7GYY3JxTJf2pNt35Df72Jh0GPQRtr
 vpno5fpX9aPYcdgMrMiGfMZ0BdSBXaGhhu+yorYWQcURgJ3Vy49SwTqv06WeAKh79mtNX+xXoZw
 qzE8L4Kg4lFpDdptwrQb+FpPVEhrkQEm8GEf5Nyx2tvfLqryi8catSk35/J/uzsp5qlLU835EIU
 8IaransvXFEhU6C18k+c62h30qofgvew1rteQfrYaSx6PxGdAtTEXpnOI90pYCWEwQPmX/DCQbT
 0YcgmhyqB+XQxd74wOy8Bm+gQiruD43x+Rs3nhY0sMsG8BZIvpj/c9uH4xIz7yLoyOAKaXwSeWP
 UKqYmouh/CnrJfHbS9dTg9yA==
X-Received: by 2002:a05:7300:1c1e:b0:386:b0db:944b with SMTP id
 5a478bee46e88-386b0db98c0mr33412575eec.22.1796257522228; 
 Wed, 02 Dec 2026 16:25:22 -0800 (PST)
X-Received: by 2002:a05:7300:1c1e:b0:386:b0db:944b with SMTP id
 5a478bee46e88-386b0db98c0mr33412543eec.22.1796257521339; 
 Wed, 02 Dec 2026 16:25:21 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm154958860eec.11.2026.12.02.16.25.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:25:20 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 6/6] docs: update docs to refer to minivm
Date: Wed,  2 Dec 2026 16:25:13 -0800
Message-Id: <20261203002513.2619922-7-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
References: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10b6f3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=VYCQPCJIAP-myWBr9oQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfX66aByjGjF1KL
 9SI2qZ6y3FCMuof2E5dovnDRz85JIc78Pxv51lTEY7vZz9fxaof1GNs+lv27MgzPZ6oCTGlZH4z
 h852JK2yE7917eyDuiX9XWSZAuB8I04=
X-Proofpoint-ORIG-GUID: Ybiffn5-SNt9icv3lO8TJE4Rz2h1MIel
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfX2RisRYSGm7Co
 f0Nbm2AUWVFpv1ORz64tHNT4W9CiNI/gWLOAG/Z+GXa5OqqaN8vUjFfKow71QmwmfnjU/BkgeRc
 VMrF3un36FZTiIgzDobUOyzPId65GK8YYKD98rsgiNdYjwYsmGOlXimKHYcj2o7C66PZZGgniCh
 mkcRBx8cnsr9NsmXDWXiF+Q3Btt89wPkiYcEyBvhfGO4IK+Pu56gUB9z1ZINlqFYSY0pdU0Ee0q
 se5jROiH4xjqxVGjB8pdMdLV9rATlhFgeXD/vYcA05rQVfFrTGn5RR1qs3D2UnU9g6jjkftqA8j
 Y6n/c+Iyvnhl2AeyqCunRl4AhRT16sxxkg0T3ZBQpY4iPIs2ww6RMPsPAiYussm4SaAy+jdZv2Q
 VkDO9JCHdEPiwqP5hbvB5PQ45VpVMHOV6QvM/Lve1b0IsHjAen0tbemD1NCqB3v0EZ2/5kp6UBw
 5RVitKF8sy59SYdhWag==
X-Proofpoint-GUID: Ybiffn5-SNt9icv3lO8TJE4Rz2h1MIel
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030001
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

