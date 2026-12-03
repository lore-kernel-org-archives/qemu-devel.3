Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35156606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fIAkDzCQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZVDaC5bk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYudW-0005uc-UY; Wed, 02 Dec 2026 19:25:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudV-0005uN-6X
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:21 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudT-0005fk-Eb
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:20 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B306XXs1942520
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 00:25:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=AikGHEouBi2uSY9/CMfRq6
 92HTnbbnKvmOx6NUiHrEY=; b=fIAkDzCQP1epBXHwIWEuLxwZJrNUzVSoTxy1v1
 Y1orZ0gurttam2wA3P+6VqHN/sq7IApjuguzmrTWd2bcwa9yJ8SnXi++RJxsSLnc
 ghWbu6T6b1AA/XQPjYYUpO9sMDQm3hoVb5yihn+iEAUflzmnbY4r539pC0lUxx/I
 crg2WDYx2aoJZpxVde8EZ1udM3cxPYuYPjEBXA29IpTua3zSiADIf7l4oBLnG1GA
 /ijaX2IBaXSuUc7MIEKNvIqkM8nwtaO9pTxEwm/2cqNlQ75FqmkttIpklYdRHyfA
 F/1yFzCRR03WGcJklS9YeS10QbjrfkhyWXidcxdIY5CRZY3Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y2t41-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 00:25:17 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-375bac6bd21so482842eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796257516; x=1796862316; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=AikGHEouBi2uSY9/CMfRq692HTnbbnKvmOx6NUiHrEY=;
 b=ZVDaC5bkXFNk40EPEVAldoE24DSv8koKes4qltJDNPCpt0gP8TkkBzoigVQedyBlPo
 MVhDiREIG7pn7RyVIgaxUwI4QCP8XhRZV/oSKExXT4hFSSSUldipv09RUVwpkhwv4PHb
 OIRK2pNo7fYBuqSjPTA6B4vz4ruAbL2OnsSdppQGJbgl0vjO0o4U6j2t9nDFZ32eSwOb
 9UcyIRccqyp2VDxWNFOZKQmqCHRlTKZWVKh/AGS2gG9yYmfA73pDJzhMTgI59svlSEIt
 an3uvRO8iuzlC6othLCDmjHKF0G9vYp0PxAQ34cA7npP+iXgt4iKu7kpAR7oQRpePp2y
 iF+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257516; x=1796862316;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AikGHEouBi2uSY9/CMfRq692HTnbbnKvmOx6NUiHrEY=;
 b=BeF8vAw6moEcZxmkZ1y6uWQFyZRg2Gn4IOJd9a2x8NGozAJY38UtEsS1rtXchQxK1q
 W8aMD4BeWXgHy7iP97712BuJkXjW3PJyConJsaTXsf75cEnDqlw7u1MUnk2vXwLmPUPL
 t/WgcskT+knVONyl708CCDKotkG81ZTXF4IOnJszk+l1do+VAMahZ6UcP0PVpDy8EPS9
 pgbtd7o0sUajKPP8erdGIsKRdzOwQPYcEpaIv1n7pSWvQ4In7JorjTNEcURb7oGPv6XJ
 ZNam39ViI7vC8Erusm4UsMFnQO2Q/c7PnyBKIla9M+qjJWF/3qGm2Yh747ZQVdliz28X
 tsPw==
X-Gm-Message-State: APuU4Z/0SxWV+Jiu/QI2Y9C3OyWPPAd1Dkxf4hzyhuTgmuoCW9nSHYDJ
 ejB4Vj/vb3aP8wFkLd1tO9wO7+nxn/aa1GiFoexv8J8OBjAhYBvQUKKO6bWkxly1i9xQmiW2P0O
 37dncNR0hMp7ushSZk++6QbPKT5VBwANvrV3H9l7y2ZArWMuVf1/JKWqOby85H9m0gg==
X-Gm-Gg: AZFdTZenE4FBJ1uxjRXPSjzQv1Tyvecs/mSn9GTm40kil0R4NZ4HZv0L3Kmo0e65fCr
 A/nZd2MDBjyeaJJXnjXCj2XpPPDGowjthKEkr6mWMxZuZi8ImADB6bkEKGabX0TUtVDBlPLZUSm
 MLRFQ8fq6Ra27VzNpw3rHyiPkE1qvlWLE4NevwgdujAKGTF4E6VdSkvY0VTuObNbeKgK4RgPey4
 K48qrxfrQDzkrl+bgfVdaJfibUlkcqHD76rvidNGfjlLFQX0NZHvohxZvS/7LGWrUkkz9KwQm05
 W0OQfWGDIddUNrLfGAJOoc2FMalrBcGNGCWj7RG8SJZwx0NtBH483YI4LTvn5Cp/JplA8hkGXmq
 ZGw/YWCO1M5i6A/Xn0b/7mZ+ZKLe0IJ9bZ+HUCwWRH6p4pViBaxFP95VkKvbM4TWCzBve79WKJp
 5GRRB+s/EdQwEK7E2PHbaySw==
X-Received: by 2002:a05:7300:ff48:b0:381:5fe2:a079 with SMTP id
 5a478bee46e88-38742b72aaamr434585eec.1.1796257515979; 
 Wed, 02 Dec 2026 16:25:15 -0800 (PST)
X-Received: by 2002:a05:7300:ff48:b0:381:5fe2:a079 with SMTP id
 5a478bee46e88-38742b72aaamr434553eec.1.1796257515159; 
 Wed, 02 Dec 2026 16:25:15 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm154958860eec.11.2026.12.02.16.25.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:25:14 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 0/6] Hexagon: add minivm bios
Date: Wed,  2 Dec 2026 16:25:07 -0800
Message-Id: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: pwfIMMwW42mZEP8OgxMNvVOq3-jn3_7o
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b10b6ed cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=6uvAgEgKfnowXaPcXqwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfX8CdXO7K2weqj
 UBBg/6dACVpmTWaPmpvXlpsuzoch0DClDgCXk9F/g4EFkL7YvOi94rCG0CGS7Rtz7XNyfPDAG4t
 7Dsj0/zD28EKhqbjPf8uQ2ECq4vYskICNoEkfCOAq25NBZt42HiDU/90/qiAilvw0cD4KqIZUiG
 jDbE8nTor776G+w/748yHde0tC2+YlS73SYSVCTKSKnaE8Fn8BZRivs1TvJFaQrSYoqhh8bqgdT
 QiHon8KqZluurDMaoSygEZWRK8lEaK/hLDAwWGazTGz5ywu32NLOb9oBa/rgn+Ci6zpwt+Sf9Av
 lGJFbydqMruGamPV29rt+A654d6yIOOFPNiBo/3a0Ef4S3/5GYVkfSRhq7dYkXXb7Qn7FOMloFp
 VklX4/AGAzx380j3Qz4922EE9pmbcBvQsKj/Y6BApqXnmQb6mqLd42Cd9xNFkGsv3jkCG/EfiJr
 BJE5+q7Frm/Z2A87nEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfX0sZq4rh00x3q
 bjETfUImM8nc7K2M2JNlSyA3OcpWj6M1n8YBD8fL09JLWibGh9ADglphS42Ox8AUPCcY+z/3tOE
 WlXG9M7l/xZ0PMk1zz3KkPEKEBJwCUM=
X-Proofpoint-GUID: pwfIMMwW42mZEP8OgxMNvVOq3-jn3_7o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030001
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bWluaXZtIGlzIGFub3RoZXIgYm9vdGxvYWRlci9WTU0gdGhhdCBpbXBsZW1lbnRzIHRoZSBIZXhh
Z29uIFZNIGludGVyZmFjZSwKbGlrZSBoMi4KCioqIFNlcmllcyBpcyBmdWxseSByZXZpZXdlZCwg
d2lsbCBpbmNsdWRlIGl0IGluIGEgUFIgd2hlbiAxMi4wIGRldmVsb3BtZW50CmJlZ2lucwoKSW4g
djI6Ci0gdXBkYXRlZCBjb21tZW50cyB0byBleHBsYWluIGhvdyB0byBnZXQgdGhlIHJ1c3QgdG9v
bGNoYWluIHRvIGJ1aWxkCm1pbml2bQoKdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3FlbXUt
ZGV2ZWwvMjAyNjEyMDEyMTQ3MTUuMzA0MjQ2NC0xLWJyaWFuLmNhaW5Ab3NzLnF1YWxjb21tLmNv
bS8KCkJyaWFuIENhaW4gKDYpOgogIHJvbXM6IGFkZCBoZXhhZ29uTVZNIHN1Ym1vZHVsZSBhbmQg
bWluaXZtIGJ1aWxkCiAgcGMtYmlvczogYWRkIHByZWJ1aWx0IG1pbml2bSBiaW5hcmllcwogIHBj
LWJpb3M6IGluc3RhbGwgYW5kIGRvY3VtZW50IHRoZSBtaW5pdm0gZmlybXdhcmUKICB0YXJnZXQv
aGV4YWdvbjogZG9uJ3Qgc3BpbiBvbiBhIHBlbmRpbmcgaW50ZXJydXB0IHdoaWxlIGluIEVYIHN0
YXRlCiAgdGVzdHMvZnVuY3Rpb25hbDogYm9vdCBMaW51eCBvbiBxY3M2NDkwLWNkc3AgdW5kZXIg
bWluaXZtCiAgZG9jczogdXBkYXRlIGRvY3MgdG8gcmVmZXIgdG8gbWluaXZtCgogTUFJTlRBSU5F
UlMgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICAxICsKIGRvY3Mvc3lzdGVt
L2hleGFnb24vY2RzcC5yc3QgICAgICAgICAgICAgICAgICB8ICAgOSArLS0KIGRvY3Mvc3lzdGVt
L2hleGFnb24vb3BlcmF0aW5nLXN5c3RlbXMucnN0ICAgICB8ICAyMyArKysrKy0tCiB0YXJnZXQv
aGV4YWdvbi9oZXhfaW50ZXJydXB0cy5jICAgICAgICAgICAgICAgfCAgMjMgKysrKy0tLQogLmdp
dG1vZHVsZXMgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICAzICsKIHBjLWJp
b3MvUkVBRE1FICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgNCArKwogcGMtYmlv
cy9oZXhhZ29uLW1pbml2bS1saWNlbnNlLnR4dCAgICAgICAgICAgIHwgIDMwICsrKysrKysrKysK
IHBjLWJpb3MvaGV4YWdvbl9taW5pdm1fcWNzNjQ5MF9jZHNwICAgICAgICAgICB8IEJpbiAwIC0+
IDEzNzQxMiBieXRlcwogcGMtYmlvcy9oZXhhZ29uX21pbml2bV9zYTg3NzVwX2Nkc3AgICAgICAg
ICAgIHwgQmluIDAgLT4gMTM3NDEyIGJ5dGVzCiBwYy1iaW9zL2hleGFnb25fbWluaXZtX3NhODc5
N3BfbnNwMCAgICAgICAgICAgfCBCaW4gMCAtPiAxMzc0MTIgYnl0ZXMKIHBjLWJpb3MvaGV4YWdv
bl9taW5pdm1fc2M4NDgweHBfbnNwMCAgICAgICAgICB8IEJpbiAwIC0+IDEzNzQxMiBieXRlcwog
cGMtYmlvcy9oZXhhZ29uX21pbml2bV9zaW0gICAgICAgICAgICAgICAgICAgIHwgQmluIDAgLT4g
MTM3NDEyIGJ5dGVzCiBwYy1iaW9zL2hleGFnb25fbWluaXZtX3NtODk3NV9uc3AgICAgICAgICAg
ICAgfCBCaW4gMCAtPiAxMzc0MTIgYnl0ZXMKIHBjLWJpb3MvbWVzb24uYnVpbGQgICAgICAgICAg
ICAgICAgICAgICAgICAgICB8ICAgNyArKysKIHJvbXMvTWFrZWZpbGUgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICB8ICAyNiArKysrKysrKwogcm9tcy9oZXhhZ29uTVZNICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHwgICAxICsKIHRlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi9t
ZXNvbi5idWlsZCAgICAgICAgICB8ICAgMiArCiB0ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVz
dF9taW5pdm1fbGludXgucHkgfCAgNTYgKysrKysrKysrKysrKysrKysrCiAxOCBmaWxlcyBjaGFu
Z2VkLCAxNjUgaW5zZXJ0aW9ucygrKSwgMjAgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2
NDQgcGMtYmlvcy9oZXhhZ29uLW1pbml2bS1saWNlbnNlLnR4dAogY3JlYXRlIG1vZGUgMTAwNjQ0
IHBjLWJpb3MvaGV4YWdvbl9taW5pdm1fcWNzNjQ5MF9jZHNwCiBjcmVhdGUgbW9kZSAxMDA2NDQg
cGMtYmlvcy9oZXhhZ29uX21pbml2bV9zYTg3NzVwX2Nkc3AKIGNyZWF0ZSBtb2RlIDEwMDY0NCBw
Yy1iaW9zL2hleGFnb25fbWluaXZtX3NhODc5N3BfbnNwMAogY3JlYXRlIG1vZGUgMTAwNjQ0IHBj
LWJpb3MvaGV4YWdvbl9taW5pdm1fc2M4NDgweHBfbnNwMAogY3JlYXRlIG1vZGUgMTAwNjQ0IHBj
LWJpb3MvaGV4YWdvbl9taW5pdm1fc2ltCiBjcmVhdGUgbW9kZSAxMDA2NDQgcGMtYmlvcy9oZXhh
Z29uX21pbml2bV9zbTg5NzVfbnNwCiBjcmVhdGUgbW9kZSAxNjAwMDAgcm9tcy9oZXhhZ29uTVZN
CiBjcmVhdGUgbW9kZSAxMDA3NTUgdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3RfbWluaXZt
X2xpbnV4LnB5CgotLSAKMi4zNC4xCgo=

