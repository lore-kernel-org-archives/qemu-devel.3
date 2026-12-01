Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD668606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEbB03xR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TqOIxgrA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYVhY-0005qn-Cc; Tue, 01 Dec 2026 16:48:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVhD-0005mz-4P
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:33 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVhA-0006KH-UU
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:30 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1JclOr2196155
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 21:47:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1vmmYJjJStZL2Is1PSn3P79tzGj0WMYqMh0ViMTfLto=; b=LEbB03xRrF1boZQ7
 rLUOavDR2ddZlAfJOZigZ4pN31WGJbpwNRodtDJFrz7az1e5/Q6Ux63hyyRw/A3b
 aqw8muXjhGvB3a4RDVzB7C58vrlD1L2vq3OS2etkbO38/2RunxiTcHKc+kP+4gtw
 Hxtq0mU46D/uZ0N5Vi6NAu87S209SzFQzgLtfyoh9pTDJ6MNnZM/2E5f6IZdjxdR
 3YhG3LB361ZTHOFERJo2VajVuiTLwP6+ss+b/1KP7m+xx+hppYimnCw902+tLtRF
 1cawQKEVahJiNaFhSyYcGp2GeeL+XMtwC75qGtTF8QakQsFVpSi9v881/Flz6WAD
 mWe96w==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k18d9g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 21:47:27 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-16bc6f3fdb1so8761480c88.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 13:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796161647; x=1796766447; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1vmmYJjJStZL2Is1PSn3P79tzGj0WMYqMh0ViMTfLto=;
 b=TqOIxgrAyPRKDUeNi4Y1gPu9iKFTYQBZH1ieRTP5JBA7Cq7a46ckulkxxD8of+d8lA
 IsK90Z5O29vfDON7yGayzmQ+rMrIjoQmP2aVQnLRVo4xunanWxuc3pl1wO338GCy+kq+
 FkT0hEho89QsQWBC1Y/UzhdlLCW8iSx39YNNViXJk7jdiBjccgvAmBq2qLl5/2AcLA69
 ViTBZ/rI12zx6xzUwRGfKbl7a4K4V2Yb2gt1XbEFkWFEcHW1rWX0coluk7KF8DsyoKu9
 I7/d2xiWcchABvSpg9jlBypdO/IZ6W5lnXCPY450LxGpdZ3ks2pw5viSuxoa5o27EUCK
 1cPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796161647; x=1796766447;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1vmmYJjJStZL2Is1PSn3P79tzGj0WMYqMh0ViMTfLto=;
 b=2Ivb03ip2f29JHlB1dQBlKFNw7GK7/rg8w0DiB3G4XvESO9E6chrhQ3VbfNi5KwbxA
 fcUygQXJ7x/BXHNzD2fTxuT4T2gp8JT1of+FZa2pVn0PMgIOz/Uyz/4hgbv1gau4p1GA
 5Hq3fblvQSZTUew+8IQRPHZ0J3M1o36Z87KKPZ4UiBUI25ObR6S10UAEZzkFVGpFzvKU
 Pi214Wh3UticLKoWlP5mwp3G5XwHwsftir2urXXDIRdl3QbXEWVbT4PmEXpuRSUD4kra
 neBJhwILaYXVkhNXMFAJFh43pUf2xV+iA0VhrVrhC9yhOViBVAujUF2KJsZcSu2+x2tb
 G4vw==
X-Gm-Message-State: APuU4Z93/QiYH5ecu+8E4DJCFGnEWNCDwZwvkTnxZr4Kgat5d/9GefLD
 v6+ludxsullGinI6EuC0TdmPLxtI+139p8rbezu70tToROBAP5oo7B3n0tEBKiZbMf4ZcrYdaxN
 nZk/16hZCLZ7X0ZgwJw/7rTENa2REivB63R6EQN6dNNoZWWNpSlOB/T7r7T+fkMKweA==
X-Gm-Gg: AZFdTZfTsVC6x90SYGoBl+hiCKAm8yPdH5wN/pzeo7X0fN/tDzAK3elT87tWoirHFHp
 gp0f41daPVDSqYqswCyMyRrpDyIqk0c3EcDc/oN9Km5+i/ovvCOSHPEOlEBfijwy+Lq+I5Zc75T
 QuxEPiNIW6HcBmBdmd+m0K8mu7+QBjyk7BDvDBejUqlrEGJJP9c5tlHlDco5idt0G7+E6K/btg5
 1n0x/vmMpD0T2bCFE9xf/2uwEHDRJ3F0qsA7R/FSrFSPQswvJWhG5VyDzLDLnXTUWEHwF+D+YI2
 swOwKr/0I+m065d5yFQ2BdXegwNiqEZTsNpeFH6ntWHM0MvDOm+1bq9NgNZ2amC24hWW9IgmCYI
 MvOdIHzApW23R7eIbxnJlU5rKo1RB0w1iPLIFu4CfxZc4RynpudzuDMDULJrjh3Pv52mWATSAYZ
 uQnXk5Y/VVcUyuL+7C1aor
X-Received: by 2002:a05:7022:b058:10b0:1b5:330f:6209 with SMTP id
 a92af1059eb24-1b5568a32damr36395286c88.20.1796161646850; 
 Tue, 01 Dec 2026 13:47:26 -0800 (PST)
X-Received: by 2002:a05:7022:b058:10b0:1b5:330f:6209 with SMTP id
 a92af1059eb24-1b5568a32damr36395257c88.20.1796161646282; 
 Tue, 01 Dec 2026 13:47:26 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm137781832c88.14.2026.12.01.13.47.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:47:25 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 6/6] docs: update docs to refer to minivm
Date: Tue,  1 Dec 2026 13:47:15 -0800
Message-Id: <20261201214715.3042464-7-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: GhJqC6avVXYFpqfoYazcdIvRHUAxHg4f
X-Proofpoint-ORIG-GUID: GhJqC6avVXYFpqfoYazcdIvRHUAxHg4f
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0f406f cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=VYCQPCJIAP-myWBr9oQA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX5J0HweUZDx1K
 kYeqbU8rA0W/na8lNosOG72HuTRsAdCO+xtBob83uzbndcvvuYkaU+f0TMipEhqWC4X8u2T2YDe
 ZCisgFYfz2YB8J+9wt+MO4TmApdTWxu8zkHA0ADpHL9KxENq5n50Z7t8gIGQl5xQMtOtF1WPtjR
 DDnsxcWpV1X0mCCLDqAvwT/OQLRJAhulx5/yzVzsuqX23nNXrSjixhh2yrd+PLpHtV2zqznDxhB
 B+cazCg8kY1d38ZnavMZSVLlQCmPWOMqKJT7UP3EJ/9NT7eCueGC84i4L+Dpo8MgMSVTaBkn1dE
 zMewgpbhOuHQtlEwxJOBbc9ejMEdPKW+V/FMZsXkFM3MgSeBnEzghyaL0ihlXPaFKzkDxX7xh+E
 kWoUmFtG6RKzsNjwM+MUd38S+QQGuABr5O6hU+7D0dtsRSVPjH7fAfBZ+Ol5U4xII256yvFE31E
 jsslDkgKO1WXhzYLDwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX7DnNJHOQ9HdF
 1iugn7KJ0yhixjF6T0RSYiD8NpJRB6691pPFPdzSkJ/xlHvwI14Hq+z4qHCuhTBgC38GHmxlJEE
 NlUJcLy29VGyXdgid1Knip2JpCT70kU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010086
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgot
LS0KIGRvY3Mvc3lzdGVtL2hleGFnb24vY2RzcC5yc3QgICAgICAgICAgICAgIHwgIDkgKysrKyst
LS0tCiBkb2NzL3N5c3RlbS9oZXhhZ29uL29wZXJhdGluZy1zeXN0ZW1zLnJzdCB8IDIzICsrKysr
KysrKysrKysrKysrKystLS0tCiAyIGZpbGVzIGNoYW5nZWQsIDI0IGluc2VydGlvbnMoKyksIDgg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9zeXN0ZW0vaGV4YWdvbi9jZHNwLnJzdCBi
L2RvY3Mvc3lzdGVtL2hleGFnb24vY2RzcC5yc3QKaW5kZXggMzU1NmQ4YThhYTAuLjRhODA5MThm
ZDE3IDEwMDY0NAotLS0gYS9kb2NzL3N5c3RlbS9oZXhhZ29uL2Nkc3AucnN0CisrKyBiL2RvY3Mv
c3lzdGVtL2hleGFnb24vY2RzcC5yc3QKQEAgLTM2LDEyICszNiwxNSBAQCB3aGVuIHJ1bm5pbmcg
YW4gdW5pbnN0YWxsZWQgYnVpbGQuCiAgICAgIC0gYGAweGEwMDAwMDAwYGAKICAgICAgLSBgYHNh
ODc5N3BfbnNwMGBgCiAKLWBgaGV4YWdvbl9sb2FkbGludXhfPHN1ZmZpeD5gYAorYGBoZXhhZ29u
X2xvYWRsaW51eF88c3VmZml4PmBgLCBgYGhleGFnb25fbWluaXZtXzxzdWZmaXg+YGAKICAgQm9v
dHMgYSBndWVzdCBvcGVyYXRpbmcgc3lzdGVtIHdyaXR0ZW4gZm9yIHRoZSBIZXhhZ29uIFZNIGlu
dGVyZmFjZS4KLSAgRGVzcGl0ZSB0aGUgbmFtZSwgaXQgaXMgbm90IHNwZWNpZmljIHRvIExpbnV4
LiBIMiBzdGFydHMgdGhlIGd1ZXN0IGZyb20KKyAgRGVzcGl0ZSB0aGUgbmFtZSwgaXQgaXMgbm90
IHNwZWNpZmljIHRvIExpbnV4LiBIMi9taW5pdm0gc3RhcnQgdGhlIGd1ZXN0IGZyb20KICAgYW4g
aW1hZ2UgdGhhdCBRRU1VIGhhcyBwbGFjZWQgYXQgdGhlIGBgLWtlcm5lbGBgIGFkZHJlc3MgaW4g
dGhlIHRhYmxlCiAgIGFib3ZlLgogCisgIEZvciBtb3JlIGluZm8gb24gbWluaXZtLCBzZWUgPGh0
dHBzOi8vZ2l0aHViLmNvbS9xdWFsY29tbS9oZXhhZ29uTVZNPi4KKyAgRm9yIG1vcmUgaW5mbyBv
biBIMiwgc2VlIDxodHRwczovL2dpdGh1Yi5jb20vcXVhbGNvbW0vaGV4YWdvbi1oeXBlcnZpc29y
Pi4KKwogYGBoZXhhZ29uX2Jvb3Rlcl88c3VmZml4PmBgCiAgIFJ1bnMgSDIgdXNlciBwcm9ncmFt
cy4gIFRoZSBib290ZXIgY3JlYXRlcyBhIFZNLCBsb2FkcyBhIHByb2dyYW0KICAgdGhhdCBpdCBy
ZWFkcyBmcm9tIHRoZSBob3N0IHRocm91Z2ggc2VtaWhvc3RpbmcsIGFuZCB3YWl0cyBmb3IgdGhl
CkBAIC01Myw1ICs1NiwzIEBAIHdoZW4gcnVubmluZyBhbiB1bmluc3RhbGxlZCBidWlsZC4KIAog
ICBQcm9ncmFtcyBhcmUgbG9hZGVkIGF0IGBgMHhhMjAwMDAwMGBgIGJ5IGRlZmF1bHQ7IHRoZSBi
b290ZXIncwogICBgYC0tZ3Vlc3RfYmFzZWBgIG9wdGlvbiBjaGFuZ2VzIHRoaXMgKGBgYXJnPS0t
aGVscGBgIGxpc3RzIGl0cyBvcHRpb25zKS4KLQotICBGb3IgbW9yZSBpbmZvLCBzZWUgPGh0dHBz
Oi8vZ2l0aHViLmNvbS9xdWFsY29tbS9oZXhhZ29uLWh5cGVydmlzb3I+LgpkaWZmIC0tZ2l0IGEv
ZG9jcy9zeXN0ZW0vaGV4YWdvbi9vcGVyYXRpbmctc3lzdGVtcy5yc3QgYi9kb2NzL3N5c3RlbS9o
ZXhhZ29uL29wZXJhdGluZy1zeXN0ZW1zLnJzdAppbmRleCBjNjRhZjI4ZTFmNS4uOTYwZTZhN2Zk
ZDQgMTAwNjQ0Ci0tLSBhL2RvY3Mvc3lzdGVtL2hleGFnb24vb3BlcmF0aW5nLXN5c3RlbXMucnN0
CisrKyBiL2RvY3Mvc3lzdGVtL2hleGFnb24vb3BlcmF0aW5nLXN5c3RlbXMucnN0CkBAIC00LDEw
ICs0LDEwIEBAIEJvb3RpbmcgZ3Vlc3Qgb3BlcmF0aW5nIHN5c3RlbXMKID09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT0KIAogSGV4YWdvbiBWTSBndWVzdHMgcmVxdWlyZSBhIEhleGFnb24g
Vk0gaG9zdC4gUUVNVSBzaGlwcyBib2FyZC1zcGVjaWZpYwotaG9zdCBmaXJtd2FyZSBpbiBgYHBj
LWJpb3NgYC4gR3Vlc3Qgb3BlcmF0aW5nIHN5c3RlbXMgYm9vdCB3aXRoIHRoZQotYGBoZXhhZ29u
X2xvYWRsaW51eF8qYGAgaW1hZ2VzOyB0aGUgYGBoZXhhZ29uX2Jvb3Rlcl8qYGAgaW1hZ2VzIHJ1
biBIMgotdXNlciBwcm9ncmFtcyBpbnN0ZWFkIChzZWUgOmRvYzpgY2RzcGApLiBTZWxlY3QgYSBt
YXRjaGluZyBtYWNoaW5lLAotZmlybXdhcmUsIGFuZCBndWVzdCBtZW1vcnkgbGF5b3V0IGZyb20g
OmRvYzpgY2RzcGAuCitob3N0IGZpcm13YXJlIGluIGBgcGMtYmlvc2BgLiBHdWVzdCBvcGVyYXRp
bmcgc3lzdGVtcyBsaWtlIGxpbnV4IGFuZAorWmVwaHlyIGNhbiBib290IHdpdGggdGhlIGBgaGV4
YWdvbl9taW5pdm1fKmBgIG9yIGBgaGV4YWdvbl9sb2FkbGludXhfKmBgIGltYWdlcy4KK1RoZSBg
YGhleGFnb25fYm9vdGVyXypgYCBpbWFnZXMgcnVuIEgyIHVzZXIgcHJvZ3JhbXMgKHNlZSA6ZG9j
OmBjZHNwYCkuCitTZWxlY3QgYSBtYXRjaGluZyBtYWNoaW5lLCBmaXJtd2FyZSwgYW5kIGd1ZXN0
IG1lbW9yeSBsYXlvdXQgZnJvbSA6ZG9jOmBjZHNwYC4KIAogTGludXgKIC0tLS0tCkBAIC0yOSw2
ICsyOSwyMSBAQCBpbiBRRU1VJ3MgRFRCOyB0aGUgZ3Vlc3QgYW5kIGl0cyBWTSBob3N0IGRldGVy
bWluZSBob3cgdGhvc2UgYXJndW1lbnRzCiBhcmUgY29uc3VtZWQuIEFkZCBhbnkgcGxhdGZvcm0t
c3BlY2lmaWMgbWVtb3J5IG9yIGRlbGF5LWNhbGlicmF0aW9uCiBwYXJhbWV0ZXJzIHJlcXVpcmVk
IGJ5IHRoZSBrZXJuZWwgaW1hZ2UuCiAKK21pbml2bQorLS0tLS0tCisKK2BgbWluaXZtYGAgaXMg
YW5vdGhlciBIZXhhZ29uIFZNIGhvc3QgZmlybXdhcmUuICBRRU1VIHNoaXBzIGEKK21hY2hpbmUt
c3BlY2lmaWMgbWluaXZtIGltYWdlIGZvciBlYWNoIHN1cHBvcnRlZCBEU1AgbWFjaGluZTsgdXNl
IGl0IHdpdGgKK3RoZSBzYW1lIGBgLWtlcm5lbGBgLCBgYC1pbml0cmRgYCwgYW5kIGBgLWFwcGVu
ZGBgIG9wdGlvbnMgYXMgSDIgbG9hZGxpbnV4LgorRm9yIGV4YW1wbGUsIGJvb3QgTGludXggb24g
dGhlIFFDUzY0OTAgQ0RTUCB3aXRoOgorCisuLiBjb2RlLWJsb2NrOjogc2gKKworICAgIHFlbXUt
c3lzdGVtLWhleGFnb24gLU0gcWNzNjQ5MC1jZHNwIC1kaXNwbGF5IG5vbmUgLXNlcmlhbCBzdGRp
byBcCisgICAgICAgIC1iaW9zIGhleGFnb25fbWluaXZtX3FjczY0OTBfY2RzcCBcCisgICAgICAg
IC1rZXJuZWwgLi92bWxpbnV4IC1pbml0cmQgLi9pbml0cmFtZnMuY3Bpby5neiBcCisgICAgICAg
IC1hcHBlbmQgImNvbnNvbGU9dHR5QU1BMCByZGluaXQ9L2luaXQiCisKIEd1ZXN0IG9wZXJhdGlu
ZyBzeXN0ZW1zIG9uIHZpcnQKIC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCiAKLS0g
CjIuMzQuMQoK

